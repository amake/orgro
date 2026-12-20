import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/actions/common.dart';
import 'package:orgro/src/components/dialogs.dart';
import 'package:orgro/src/components/view_settings.dart';
import 'package:orgro/src/debug.dart';
import 'package:orgro/src/pages/editor/actions.dart';
import 'package:orgro/src/pages/editor/clipboard.dart';
import 'package:orgro/src/pages/editor/util.dart';
import 'package:orgro/src/restoration.dart';
import 'package:orgro/src/util.dart';

const _kEditorToolbarReservedHeight = kMinInteractiveDimension + 16;

final editorTextFieldKey = GlobalKey(debugLabel: 'editor_text_field');

class EditorPage extends StatefulWidget {
  const EditorPage({
    required this.docId,
    required this.text,
    required this.title,
    required this.requestFocus,
    super.key,
  });

  final String docId;
  final String text;
  final String title;
  final bool requestFocus;

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> with RestorationMixin {
  @override
  String get restorationId => 'editor_page';

  bool get _dirty => _controller.value.text != widget.text;
  bool _maybeDirty = false;
  late String _previousText;

  late FullyRestorableTextEditingController _controller;
  late UndoHistoryController _undoController;
  late TextStyle _textStyle;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _previousText = widget.text;
    _controller = FullyRestorableTextEditingController(text: widget.text)
      ..addListener(_onTextChanged);
    _undoController = UndoHistoryController();
    if (widget.requestFocus) {
      _focusNode.requestFocus();
    }
  }

  void _onTextChanged() {
    final value = _controller.value.value;

    final previousText = _previousText;
    _previousText = value.text;

    if (!_maybeDirty) {
      setState(() => _maybeDirty = true);
    }

    if (lineBreakInserted(previousText, value)) {
      // TODO(aaron): It would be nice to handle this via normal intent
      // dispatch, but the context here doesn't include the Actions below
      AfterNewLineAction.directlyApply(_controller.value);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _textStyle = ViewSettings.of(context).forScope(widget.docId).textStyle;
  }

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_controller, 'controller');

    // Android may recreate the editor after the picker intent destroys MainActivity.
    if (Platform.isAndroid) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_retrieveLostPickerData());
      });
    }
  }

  Future<void> _retrieveLostPickerData() async {
    try {
      final response = await ImagePicker().retrieveLostData();
      if (!mounted || response.isEmpty) return;

      final files = response.files;
      if (files != null && files.isNotEmpty) {
        await insertImagesFromPicker(
          context,
          files.map((file) => file.path).toList(growable: false),
          _controller.value,
        );
        return;
      }

      final exception = response.exception;
      if (exception != null) throw exception;
      if (files == null) {
        throw StateError('Lost image picker data contained no files or error');
      }
    } catch (e, s) {
      logError(e, s);
      if (mounted) showErrorSnackBar(context, e);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _focusNode.dispose();
    _undoController.dispose();
  }

  final _shortcuts = <ShortcutActivator, Intent>{
    LogicalKeySet(platformShortcutKey, LogicalKeyboardKey.keyW):
        const CloseViewIntent(),
    LogicalKeySet(platformShortcutKey, LogicalKeyboardKey.keyS):
        const SaveChangesIntent(),
    LogicalKeySet(platformShortcutKey, LogicalKeyboardKey.keyB):
        const MakeBoldIntent(),
    LogicalKeySet(platformShortcutKey, LogicalKeyboardKey.keyI):
        const MakeItalicIntent(),
    LogicalKeySet(platformShortcutKey, LogicalKeyboardKey.keyU):
        const MakeUnderlineIntent(),
    // TODO(aaron): Test these. I don't have a keyboard with these keys.
    const SingleActivator(LogicalKeyboardKey.copy):
        CopySelectionTextIntent.copy,
    const SingleActivator(LogicalKeyboardKey.cut): CopySelectionTextIntent.cut(
      SelectionChangedCause.keyboard,
    ),
    const SingleActivator(LogicalKeyboardKey.paste): PasteTextIntent(
      SelectionChangedCause.keyboard,
    ),
  };

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_maybeDirty,
      onPopInvokedWithResult: _onPopInvoked,
      child: Shortcuts(
        shortcuts: _shortcuts,
        child: EditorActions(
          controller: _controller.value,
          onSave: _save,
          child: FocusScope(
            autofocus: true,
            child: Scaffold(
              appBar: AppBar(
                title: Text(widget.title),
                systemOverlayStyle: .light,
                actions: [
                  IconButton(
                    tooltip: context.l10n.tooltipApplyChanges,
                    onPressed: _save,
                    icon: const Icon(Icons.check),
                  ),
                ],
              ),
              body: LayoutBuilder(
                builder: (context, constraints) {
                  final toolbarBottomInset =
                      _kEditorToolbarReservedHeight +
                      MediaQuery.paddingOf(context).bottom;
                  return Stack(
                    children: [
                      SingleChildScrollView(
                        controller: PrimaryScrollController.of(context),
                        padding: EdgeInsets.only(bottom: toolbarBottomInset),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: TextField(
                            key: editorTextFieldKey,
                            controller: _controller.value,
                            undoController: _undoController,
                            focusNode: _focusNode,
                            maxLines: null,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                            ),
                            scrollPadding: EdgeInsets.fromLTRB(
                              20,
                              20,
                              20,
                              toolbarBottomInset + 20,
                            ),
                            textCapitalization: .sentences,
                            style: _textStyle,
                            contentInsertionConfiguration:
                                ContentInsertionConfiguration(
                                  allowedMimeTypes: [
                                    'image/jpeg',
                                    'image/png',
                                    'image/gif',
                                    'image/webp',
                                    'image/heic',
                                    'image/heif',
                                    'image/avif',
                                    'image/svg+xml',
                                  ],
                                  onContentInserted: _onContentInserted,
                                ),
                            contextMenuBuilder: (_, editableTextState) =>
                                ContextMenuItemsWithImagePaste(
                                  editableTextState: editableTextState,
                                  controller: _controller.value,
                                  parentContext: context,
                                ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: TextFieldTapRegion(
                          child: _EditorToolbar(
                            undoController: _undoController,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onPopInvoked(bool didPop, dynamic result) async {
    if (didPop) return;

    final navigator = Navigator.of(context);
    if (!_dirty) {
      navigator.pop();
      return;
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => const DiscardChangesDialog(),
    );
    if (result == true) navigator.pop();
  }

  void _save() {
    final text = _controller.value.text;
    final result = text != widget.text ? text.withTrailingLineBreak() : null;
    Navigator.pop(context, result);
  }

  Future<void> _onContentInserted(KeyboardInsertedContent content) async {
    debugPrint(
      'Content inserted: ${content.mimeType}, ${content.uri}, hasData: ${content.hasData}',
    );
    try {
      await pasteImagesFromKeyboard(context, content, _controller.value);
    } catch (e, s) {
      logError(e, s);
      if (mounted) showErrorSnackBar(context, e);
    }
  }
}

class _EditorToolbar extends StatelessWidget {
  const _EditorToolbar({required this.undoController});

  final UndoHistoryController undoController;

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(12));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Material(
          borderRadius: borderRadius,
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).highlightColor,
              borderRadius: borderRadius,
            ),
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: TooltipTheme(
                data: TooltipTheme.of(context).copyWith(preferBelow: false),
                child: Row(
                  children: [
                    ValueListenableBuilder(
                      valueListenable: undoController,
                      builder: (context, value, _) => IconButton(
                        tooltip: context.l10n.tooltipUndo,
                        icon: const Icon(Icons.undo),
                        onPressed: value.canUndo ? undoController.undo : null,
                      ),
                    ),
                    ValueListenableBuilder(
                      valueListenable: undoController,
                      builder: (context, value, _) => IconButton(
                        tooltip: context.l10n.tooltipRedo,
                        icon: const Icon(Icons.redo),
                        onPressed: value.canRedo ? undoController.redo : null,
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipInsertHeadline,
                      icon: const Icon(Icons.emergency),
                      onPressed: Actions.handler(
                        context,
                        const InsertHeadlineIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipToggleUnorderedList,
                      icon: const Icon(Icons.format_list_bulleted),
                      onPressed: Actions.handler(
                        context,
                        const ToggleListItemIntent(ordered: false),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipToggleOrderedList,
                      icon: const Icon(Icons.format_list_numbered),
                      onPressed: Actions.handler(
                        context,
                        const ToggleListItemIntent(ordered: true),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipDecreaseIndent,
                      icon: const Icon(Icons.format_indent_decrease),
                      onPressed: Actions.handler(
                        context,
                        const ChangeIndentIntent(increase: false),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipIncreaseIndent,
                      icon: const Icon(Icons.format_indent_increase),
                      onPressed: Actions.handler(
                        context,
                        const ChangeIndentIntent(increase: true),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipBold,
                      icon: const Icon(Icons.format_bold),
                      onPressed: Actions.handler(
                        context,
                        const MakeBoldIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipItalic,
                      icon: const Icon(Icons.format_italic),
                      onPressed: Actions.handler(
                        context,
                        const MakeItalicIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipUnderline,
                      icon: const Icon(Icons.format_underline),
                      onPressed: Actions.handler(
                        context,
                        const MakeUnderlineIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipStrikethrough,
                      icon: const Icon(Icons.format_strikethrough),
                      onPressed: Actions.handler(
                        context,
                        const MakeStrikethroughIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipCode,
                      icon: const Icon(Icons.code),
                      onPressed: Actions.handler(
                        context,
                        const MakeCodeIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipInsertLink,
                      icon: const Icon(Icons.link),
                      onPressed: Actions.handler(
                        context,
                        const InsertLinkIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipInsertDate,
                      icon: const Icon(Icons.calendar_today),
                      onPressed: Actions.handler(
                        context,
                        const InsertDateIntent(active: false),
                      ),
                      onLongPress: Actions.handler(
                        context,
                        const InsertDateIntent(active: true),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipInsertPhoto,
                      icon: const Icon(Icons.add_photo_alternate),
                      onPressed: Actions.handler(
                        context,
                        const InsertPhotoIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipTakePhoto,
                      icon: const Icon(Icons.photo_camera),
                      onPressed: Actions.handler(
                        context,
                        const TakePhotoIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipSubscript,
                      icon: const Icon(Icons.subscript),
                      onPressed: Actions.handler(
                        context,
                        const MakeSubscriptIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipSuperscript,
                      icon: const Icon(Icons.superscript),
                      onPressed: Actions.handler(
                        context,
                        const MakeSuperscriptIntent(),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.tooltipEncryptSection,
                      icon: const Icon(Icons.lock_outline),
                      onPressed: Actions.handler(
                        context,
                        const EncryptSectionIntent(),
                      ),
                    ),
                    // TODO(aaron): Offer more quick-insert actions?
                    // - Code blocks
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/components/document_provider.dart';
import 'package:orgro/src/util.dart';

PopupMenuItem<VoidCallback> undoMenuItem(
  BuildContext context, {
  required VoidCallback onChanged,
}) {
  return PopupMenuItem<VoidCallback>(
    value: onChanged,
    enabled: DocumentProvider.of(context).canUndo,
    child: Text(context.l10n.menuItemUndo),
  );
}

PopupMenuItem<VoidCallback> redoMenuItem(
  BuildContext context, {
  required VoidCallback onChanged,
}) {
  return PopupMenuItem<VoidCallback>(
    value: onChanged,
    enabled: DocumentProvider.of(context).canRedo,
    child: Text(context.l10n.menuItemRedo),
  );
}

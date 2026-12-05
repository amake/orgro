import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/util.dart';

PopupMenuItem<VoidCallback> readerModeMenuItem(
  BuildContext context, {
  required bool enabled,
  required void Function(bool) onChanged,
}) {
  return CheckedPopupMenuItem<VoidCallback>(
    checked: enabled,
    value: () => onChanged(!enabled),
    child: Text(context.l10n.menuItemReaderMode),
  );
}

class ReaderModeButton extends StatelessWidget {
  const ReaderModeButton({
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  final bool enabled;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.tooltipReaderMode,
      icon: const Icon(Icons.chrome_reader_mode),
      color: enabled ? Theme.of(context).colorScheme.secondary : null,
      onPressed: () => onChanged(!enabled),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/util.dart';

PopupMenuItem<VoidCallback> wakelockMenuItem(
  BuildContext context, {
  required bool enabled,
  required void Function(bool) onChanged,
}) {
  return CheckedPopupMenuItem<VoidCallback>(
    checked: enabled,
    value: () => onChanged(!enabled),
    child: Text(context.l10n.menuItemWakelock),
  );
}

class WakelockButton extends StatelessWidget {
  const WakelockButton({
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  final bool enabled;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.tooltipWakelock,
      icon: const Icon(Icons.light_mode),
      color: enabled ? Theme.of(context).colorScheme.secondary : null,
      onPressed: () => onChanged(!enabled),
    );
  }
}

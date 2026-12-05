import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/util.dart';

PopupMenuItem<VoidCallback> fullWidthMenuItem(
  BuildContext context, {
  required bool enabled,
  required void Function(bool) onChanged,
}) {
  return CheckedPopupMenuItem<VoidCallback>(
    checked: enabled,
    value: () => onChanged(!enabled),
    child: Text(context.l10n.menuItemFullWidth),
  );
}

class FullWidthButton extends StatelessWidget {
  const FullWidthButton({
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  final bool enabled;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.tooltipFullWidth,
      icon: Transform.rotate(angle: pi / 2, child: const Icon(Icons.expand)),
      color: enabled ? Theme.of(context).colorScheme.secondary : null,
      onPressed: () => onChanged(!enabled),
    );
  }
}

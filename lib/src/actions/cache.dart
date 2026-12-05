import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/cache.dart';
import 'package:orgro/src/util.dart';

PopupMenuItem<VoidCallback> clearCacheMenuItem(BuildContext context) {
  final scaffoldMessenger = ScaffoldMessenger.of(context);
  final snackBar = SnackBar(
    content: Text(context.l10n.snackbarMessageCacheCleared),
  );
  return PopupMenuItem<VoidCallback>(
    value: () async {
      await clearCaches();
      scaffoldMessenger.showSnackBar(snackBar);
    },
    child: Text(context.l10n.menuItemClearCache),
  );
}

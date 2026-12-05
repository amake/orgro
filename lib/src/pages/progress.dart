import 'package:material_ui/material_ui.dart';
import 'package:orgro/src/util.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pageTitleLoading)),
      body: const Center(child: CircularProgressIndicator()),
    );
  }
}

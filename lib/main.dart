import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:orgro/l10n/app_localizations.dart';
import 'package:orgro/src/agenda/agenda.dart';
import 'package:orgro/src/background_tasks.dart';
import 'package:orgro/src/cache.dart';
import 'package:orgro/src/components/remembered_files.dart';
import 'package:orgro/src/debug.dart';
import 'package:orgro/src/entitlements.dart';
import 'package:orgro/src/pages/pages.dart';
import 'package:orgro/src/preferences.dart';
import 'package:orgro/src/quick_actions.dart';
import 'package:orgro/src/routes/routes.dart';
import 'package:orgro/theme.dart';

final startKey = GlobalKey<StartPageState>();

void main() async {
  initializeTimezoneFallback();

  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'google_fonts',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
    yield LicenseEntryWithLineBreaks([
      'LineReader',
    ], await rootBundle.loadString('assets/licenses/LICENSE-LineReader.txt'));
  });

  if (kReleaseMode) {
    // Disable debug printing for release builds
    debugPrint = debugPrintNoop;
  }

  initDeepLinks();

  runApp(buildApp());

  try {
    await clearTemporaryAttachments();
  } catch (e, s) {
    logError(e, s);
  }

  try {
    await cleanNotficationsLockfile();
  } catch (e, s) {
    logError(e, s);
  }
}

Widget buildApp({bool isTest = false}) => ExecutionMode(
  isTest: isTest,
  child: UserEntitlements(
    child: Preferences(
      isTest: isTest,
      child: RememberedFiles(child: const _MyApp()),
    ),
  ),
);

class ExecutionMode extends InheritedWidget {
  static ExecutionMode of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ExecutionMode>()!;

  const ExecutionMode({required this.isTest, super.key, required super.child});

  final bool isTest;

  @override
  bool updateShouldNotify(ExecutionMode oldWidget) =>
      isTest != oldWidget.isTest;
}

// Not the "real" splash screen; just something to cover the blank while waiting
// for Preferences to load
class _Splash extends StatelessWidget {
  const _Splash();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: orgroPrimaryColor,
    );
  }
}

class _MyApp extends StatelessWidget {
  const _MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      restorationScopeId: 'orgro_root',
      // Work around https://github.com/flutter/flutter/issues/191072 by
      // avoiding using AppLocalizations.localizationDelegates and specifying
      // the delegates manually
      //
      // TODO(aaron): Remove pending upstream fix
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: !kScreenshotMode,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: orgroLightTheme,
      darkTheme: orgroDarkTheme,
      themeMode: Preferences.of(context, PrefsAspect.appearance).themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Preferences.of(context, PrefsAspect.init).isInitialized
            ? QuickActions(
                child: BackgroundTasks(child: StartPage(key: startKey)),
              )
            : const _Splash(),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
      ),
      onGenerateRoute: onGenerateRoute,
    );
  }
}

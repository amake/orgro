import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:orgro/l10n/app_localizations.dart';
import 'package:orgro/main.dart';
import 'package:orgro/src/agenda/agenda.dart';
import 'package:orgro/src/debug.dart';
import 'package:orgro/src/preferences.dart';
import 'package:orgro/src/util.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

class BackgroundTasks extends StatefulWidget {
  const BackgroundTasks({required this.child, super.key});

  final Widget child;

  @override
  State<BackgroundTasks> createState() => _BackgroundTasksState();
}

class _BackgroundTasksState extends State<BackgroundTasks> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(minutes: 15),
      (_) => _handleBackgroundFetch('periodic timer'),
    );
  }

  bool _inited = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_inited && !ExecutionMode.of(context).isTest) {
      _doInit();
      _inited = true;
    }
  }

  void _doInit() async {
    try {
      final localizations = context.l10n;
      final workmanager = Workmanager();
      await workmanager.initialize(backgroundTaskDispatcher);
      await initNotifications(localizations);
      // Background refresh is automatically scheduled on iOS
      if (Platform.isAndroid) {
        await workmanager.registerPeriodicTask(
          kAgendaUpdateTask,
          kAgendaUpdateTask,
          frequency: const Duration(minutes: 15),
          initialDelay: const Duration(minutes: 7),
          existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
        );
      }
      // Run once at startup
      _handleBackgroundFetch('startup');
    } catch (e, s) {
      logError(e, s);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _timer.cancel();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

@pragma('vm:entry-point')
void backgroundTaskDispatcher() {
  DartPluginRegistrant.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();

  Workmanager().executeTask((task, inputData) async {
    debugPrint('Background task triggered: $task');

    try {
      await syncTimezone();
      switch (task) {
        case kAgendaUpdateTask:
          // Custom task to update agenda notifications
          await _handleBackgroundFetch(task);
          break;
        case Workmanager.iOSBackgroundTask:
          // iOS Background Fetch task
          await _handleBackgroundFetch(task);
          break;
        default:
          debugPrint('Unknown background task: $task');
      }
    } catch (e, s) {
      debugPrint('ExecuteTask error: $e\n$s');
    }

    return Future.value(true);
  });
}

Future<void> _handleBackgroundFetch(String debugLabel) async {
  debugPrint('Background fetch triggered ($debugLabel)');

  final prefs = await PreferencesData.fromSharedPreferences(
    SharedPreferencesAsync(),
  );

  final localizationsResolver = LocalizationsResolver(
    supportedLocales: AppLocalizations.supportedLocales,
  );
  final locale = localizationsResolver.locale;
  final localizations = lookupAppLocalizations(locale);

  debugPrint('Going to set notifications for all agenda docs; locale: $locale');

  if (prefs.agendaOSNotificationsEnabled) {
    await setNotificationsForAllAgendaDocuments(
      prefs.agendaFileJsons,
      localizations,
      prefs.accessibleDirs,
      prefs.eventNotificationTime,
      prefs.allDayEventNotificationTime,
    );
  }
}

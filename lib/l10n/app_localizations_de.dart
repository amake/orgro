// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Orgro';

  @override
  String get menuItemAppearance => 'Aussehen';

  @override
  String get menuItemSettings => 'Einstellungen';

  @override
  String get menuItemClearCache => 'Clear cache';

  @override
  String get menuItemOrgroManual => 'Orgro Handbuch';

  @override
  String get menuItemOrgManual => 'Org Handbuch';

  @override
  String get menuItemTestFile => 'Testdatei';

  @override
  String get menuItemAbout => 'Über';

  @override
  String get menuItemOpenUrl => 'Öffne URL';

  @override
  String get quickActionNewDocument => 'Neues Dokument';

  @override
  String quickActionTopPin(String name) {
    return 'Öffne $name';
  }

  @override
  String get appearanceModeAutomatic => 'Automatisch';

  @override
  String get appearanceModeLight => 'Hell';

  @override
  String get appearanceModeDark => 'Dunkel';

  @override
  String get settingsScreenTitle => 'Einstellungen';

  @override
  String get settingsSectionAppearance => 'Aussehen';

  @override
  String get settingsSectionDefaultText => 'Vorgegebener Text';

  @override
  String get settingsSectionAgenda => 'Agenda';

  @override
  String get settingsSectionDataManagement => 'Datenverwaltung';

  @override
  String get settingsSectionDonate => 'Donate';

  @override
  String get settingsSectionPurchase => 'Purchase';

  @override
  String get agendaNotificationsChannelName => 'Agenda Benachrichtigungen';

  @override
  String get agendaNotificationsChannelDescription =>
      'Benachrichtigungen für Org Agenda Einträge';

  @override
  String get agendaNotificationsActionView => 'View';

  @override
  String get settingsItemLoading => 'Ladet…';

  @override
  String get settingsItemTheme => 'Theme';

  @override
  String get settingsItemTextScale => 'Größe';

  @override
  String get settingsItemFontFamily => 'Schriftart';

  @override
  String get settingsItemDefaultTextPreviewString =>
      'This is what document text will look like in the selected font and scale.\n\nTap to edit.';

  @override
  String get settingsItemEnableAgendaPrompts =>
      'Ask to add documents to agenda';

  @override
  String settingsItemInspectNotifications(num n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString offene Benachrichtigungen',
      one: '1 offene Benachrichtigung',
      zero: 'Keine Benachrichtigungen',
    );
    return '$_temp0';
  }

  @override
  String get settingsItemGrantNotificationPermissions => 'Enable notifications';

  @override
  String get settingsItemEnableAgendaNotifications => 'Agenda notifications';

  @override
  String get settingsItemEventNotificationTime => 'Event notification time';

  @override
  String get eventNotificationTimeAtEventTime => 'At event time';

  @override
  String get eventNotificationTimeFiveMinutesBefore => '5 minutes before';

  @override
  String get eventNotificationTimeTenMinutesBefore => '10 minutes before';

  @override
  String get eventNotificationTimeFifteenMinutesBefore => '15 minutes before';

  @override
  String get eventNotificationTimeThirtyMinutesBefore => '30 minutes before';

  @override
  String get eventNotificationTimeOneHourBefore => '1 hour before';

  @override
  String get eventNotificationTimeTwoHoursBefore => '2 hours before';

  @override
  String get eventNotificationTimeOneDayBefore => '1 day before';

  @override
  String get eventNotificationTimeTwoDaysBefore => '2 days before';

  @override
  String get eventNotificationTimeOneWeekBefore => '1 week before';

  @override
  String get settingsItemAllDayEventNotificationTime =>
      'All-day event notification time';

  @override
  String allDayEventNotificationTimeAtEventTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return 'On event day ($timeString)';
  }

  @override
  String allDayEventNotificationTimeOneDayBefore(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '1 day before ($timeString)';
  }

  @override
  String allDayEventNotificationTimeTwoDaysBefore(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '2 days before ($timeString)';
  }

  @override
  String allDayEventNotificationTimeOneWeekBefore(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '1 week before ($timeString)';
  }

  @override
  String get settingsDialogNotificationsTitle => 'Offene Benachrichtigungen';

  @override
  String get settingsItemClearNotifications => 'Lösche alle Benachrichtigungen';

  @override
  String get settingsItemClearAgenda => 'Clear agenda';

  @override
  String get confirmClearAgendaDialogTitle => 'Clear agenda?';

  @override
  String confirmClearAgendaDialogMessage(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n agenda files',
      one: 'agenda file',
    );
    return 'The following $_temp0 will no longer be tracked. This action can’t be undone.';
  }

  @override
  String get confirmClearAgendaActionClear => 'Clear';

  @override
  String get confirmClearAgendaActionCancel => 'Cancel';

  @override
  String get settingsActionClearCache => 'Cache löschen';

  @override
  String get settingsActionResetPreferences => 'Einstellungen zurücksetzen';

  @override
  String get settingsActionResetPermissions => 'Reset permissions';

  @override
  String get snackbarMessageNotificationsCleared =>
      'Benachrichtigungen gelöscht';

  @override
  String get snackbarMessageAgendaCleared => 'Agenda cleared';

  @override
  String get snackbarMessageCacheCleared => 'Cache gelöscht';

  @override
  String get snackbarMessagePreferencesReset => 'Einstellungen zurückgesetzt';

  @override
  String get snackbarMessagePermissionsReset => 'Permissions reset';

  @override
  String get confirmResetPreferencesDialogTitle => 'Einstellungen löschen?';

  @override
  String get confirmResetPreferencesDialogMessage =>
      'Es werden alle Einstellungen zurückgesetzt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get confirmResetPreferencesActionReset => 'Löschen';

  @override
  String get confirmResetPreferencesActionCancel => 'Abbrechen';

  @override
  String get aboutLinkSupport => 'Unterstützung · Feedback';

  @override
  String get aboutLinkChangelog => 'Changelog';

  @override
  String get buttonOpenFile => 'Öffne Datei';

  @override
  String get buttonCreateFile => 'Erstelle Datei';

  @override
  String get buttonOpenOrgroManual => 'Öffne Orgro Handbuch';

  @override
  String get buttonOpenOrgManual => 'Öffne Org Handbuch';

  @override
  String get buttonOpenUrl => 'Öffne URL';

  @override
  String get tooltipCreateFile => 'Create file';

  @override
  String get tooltipOpenFile => 'Open file';

  @override
  String get buttonSupport => 'Support · Feedback';

  @override
  String buttonVersion(String version) {
    return 'v$version';
  }

  @override
  String get sectionHeaderPinnedFiles => 'Angeheftete Dateien';

  @override
  String get sectionHeaderRecentFiles => 'Letzte Dateien';

  @override
  String get recentFilesSortDialogTitle => 'Sorte nach';

  @override
  String get sortKeyLastOpened => 'Letztens geöffnet';

  @override
  String get sortKeyName => 'Name';

  @override
  String get sortKeyLocation => 'Ort';

  @override
  String get sortOrderAscending => 'Aufsteigend';

  @override
  String get sortOrderDescending => 'Absteigend';

  @override
  String get fileSourceDocuments => 'Dokumente';

  @override
  String get fileSourceDownloads => 'Downloads';

  @override
  String get fileSourceGoogleDrive => 'Google Drive';

  @override
  String get filesTabTitle => 'Files';

  @override
  String get agendaTabTitle => 'Agenda';

  @override
  String get unknownAgendaTitle => 'Unknown';

  @override
  String get emptyAgendaMessage => 'No pending agenda items found';

  @override
  String get notFoundDialogTitle => 'Not found';

  @override
  String get notFoundDialogBody =>
      'The file you are trying to open could not be found. It may have been moved or deleted. You can provide access to a parent directory (recommended), try to locate the file manually, or remove it from the list of recent files.';

  @override
  String get notFoundDialogNoDirAccessBody =>
      'The file you are trying to open could not be found. It may have been moved or deleted. You can try to locate the file manually or remove it from the list of recent files.';

  @override
  String get notFoundDialogActionGrantAccess =>
      'Grant access to parent directory';

  @override
  String get notFoundDialogActionLocate => 'Locate file';

  @override
  String get notFoundDialogActionRemove => 'Remove from recent files';

  @override
  String get menuItemReaderMode => 'Lesemodus';

  @override
  String get menuItemWakelock => 'Keep screen on';

  @override
  String get menuItemFullWidth => 'Volle breite';

  @override
  String get menuItemScrollTop => 'Nach oben scrollen';

  @override
  String get menuItemScrollBottom => 'Nach unten scrollen';

  @override
  String get menuItemUndo => 'Rückgängig';

  @override
  String get menuItemRedo => 'Wiederholen';

  @override
  String get tooltipFullWidth => 'Toggle full width';

  @override
  String get tooltipReaderMode => 'Toggle reader mode';

  @override
  String get tooltipWakelock => 'Keep screen on';

  @override
  String get tooltipScrollTop => 'Scroll to top';

  @override
  String get tooltipScrollBottom => 'Scroll to bottom';

  @override
  String get tooltipTextStyle => 'Text style';

  @override
  String get tooltipDecreaseTextScale => 'Decrease text scale';

  @override
  String get tooltipIncreaseTextScale => 'Increase text scale';

  @override
  String get tooltipCycleVisibility => 'Cycle visibility';

  @override
  String get tooltipEditDocument => 'Edit document';

  @override
  String get tooltipSearchDocument => 'Search document';

  @override
  String get tooltipPreviousSearchHit => 'Previous search result';

  @override
  String get tooltipNextSearchHit => 'Next search result';

  @override
  String get hintTextSearch => 'Suchen…';

  @override
  String get tooltipClearSearch => 'Clear search';

  @override
  String searchHits(num n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString Ergebnisse',
      one: '1 Ergebnis',
      zero: '0 Ergebnisse',
    );
    return '$_temp0';
  }

  @override
  String searchResultSelection(num current, num total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$currentString / $totalString';
  }

  @override
  String get customFilterChipName => 'Benutzerdefiniert';

  @override
  String get snackbarMessageNeedsDirectoryPermissions =>
      'Orgro hat nicht die Berechtigung um relative Links aufzulösen';

  @override
  String get snackbarActionGrantAccess => 'Zugriff erlauben';

  @override
  String get snackbarMessageNeedsEncryptionKey =>
      'Konnte nicht Speichern. Verschlüsselungspasswort fehlt.';

  @override
  String get snackbarActionEnterEncryptionKey => 'Passwort eingeben';

  @override
  String get snackbarMessageNeedsNotificationsPermissions =>
      'Orgro doesn’t have permission to send notifications';

  @override
  String get snackbarActionGrantNotificationsPermissions => 'Allow';

  @override
  String get dialogTitleError => 'Fehler';

  @override
  String get dialogActionConfirm => 'OK';

  @override
  String get dialogActionCancel => 'Abbrechen';

  @override
  String get dialogActionHelp => 'Hilfe';

  @override
  String get pageTitleError => 'Fehler';

  @override
  String get pageTitleLoading => 'Ladet…';

  @override
  String pageTitleNarrow(String name) {
    return '$name › Beschränkt';
  }

  @override
  String pageTitleEditing(String name) {
    return '$name › Bearbeiten';
  }

  @override
  String get sectionActionNarrow => 'Beschränkt';

  @override
  String get sectionActionCycleTodo => 'TODO wechseln';

  @override
  String get bannerBodyRemoteImages =>
      'Dieses Dokument beinhaltet Bilder aus externen Quellen. Sollen diese Bilder geladen werden?';

  @override
  String get bannerBodyActionShowAlways => 'Immer';

  @override
  String get bannerBodyActionShowNever => 'Nie';

  @override
  String get bannerBodyActionShowOnce => 'Nur dieses Mal';

  @override
  String get bannerBodyRelativeLinks =>
      'Dieses Dokument beinhaltet relative Links. Zugriff erlauben?';

  @override
  String get bannerBodyActionGrantNotNow => 'Nicht jetzt';

  @override
  String get bannerBodyActionGrantNever => 'Nie';

  @override
  String get bannerBodyActionGrantNow => 'Zugriff erlauben';

  @override
  String get bannerBodySaveDocument =>
      'Would you like to save changes as you make them?';

  @override
  String get bannerBodyActionSaveAlways => 'Immer';

  @override
  String get bannerBodyActionSaveNever => 'Nie';

  @override
  String get bannerBodyActionSaveOnce => 'Nur dieses Mal';

  @override
  String get bannerBodyDecryptContent =>
      'Dieses Dokument beinhaltet verschlüsselte Inhalte. Jetzt entschlüsseln?';

  @override
  String get bannerBodyActionDecryptNow => 'Entschlüsseln';

  @override
  String get bannerBodyActionDecryptNotNow => 'Nicht jetzt';

  @override
  String get bannerBodyActionDecryptNever => 'Nie';

  @override
  String get bannerBodyAddToAgenda => 'Add this file to your agenda?';

  @override
  String get bannerBodyActionAgendaAdd => 'Add';

  @override
  String get bannerBodyActionAgendaNotNow => 'Nicht jetzt';

  @override
  String get bannerBodyActionAgendaNever => 'Nie';

  @override
  String get transclusionPermissionsMessage =>
      'Transclusion requires directory access permissions.';

  @override
  String get saveChangesDialogTitle => 'Änderungen speichern?';

  @override
  String get saveChangesDialogMessage =>
      'Orgro kann deine Änderungen nicht speichern.';

  @override
  String get saveChangesDialogForbiddenMessage =>
      'You chose to forbid Orgro from saving back to the original file.';

  @override
  String get saveActionShare => 'Teilen';

  @override
  String get saveActionDiscard => 'Verwerfen';

  @override
  String get saveActionSaveAs => 'Speichern als';

  @override
  String get discardChangesDialogTitle => 'Änderung verwerfen?';

  @override
  String get discardActionDiscard => 'Verwerfen';

  @override
  String get discardActionCancel => 'Abbrechen';

  @override
  String get savedMessage => 'Gespeichert';

  @override
  String get inputDecryptionPasswordDialogTitle =>
      'Passwort für Entschlüsselung eingeben';

  @override
  String get inputEncryptionPasswordDialogTitle =>
      'Passwort für Verschlüsselung eingeben';

  @override
  String get inputEncryptionPasswordDialogBody =>
      'Dieses Password wird für die Verschlüsselung der Org Crypt Teile benutzt.';

  @override
  String get inputCustomFilterDialogTitle => 'Benutzerdefinierter Filter';

  @override
  String get inputCustomFilterDialogHistoryButton => 'Verlauf';

  @override
  String get loadingProgressDialogTitle => 'Laden…';

  @override
  String get preparingProgressDialogTitle => 'Vorbereiten…';

  @override
  String get decryptingProgressDialogTitle => 'Entschlüsseln…';

  @override
  String get encryptingProgressDialogTitle => 'Verschlüsseln…';

  @override
  String get serializingProgressDialogTitle => 'Serialisieren…';

  @override
  String get savingProgressDialogTitle => 'Speichern…';

  @override
  String get searchingProgressDialogTitle => 'Suchen…';

  @override
  String get citationsDialogTitle => 'Zitate';

  @override
  String get citationsDialogOpenLink => 'Open link';

  @override
  String get createFileDialogTitle => 'Neue Datei erstellen';

  @override
  String get createFileDefaultName => 'unbenannt.org';

  @override
  String get saveAsDialogTitle => 'Speichern als';

  @override
  String get inputUrlDialogTitle => 'URL eingeben';

  @override
  String get startTimePickerTitle => 'Startzeit eingeben';

  @override
  String get endTimePickerTitle => 'Endzeit eingeben';

  @override
  String get captureToDialogTitle => 'Capture to';

  @override
  String get captureToClipboardItem => 'Clipboard';

  @override
  String get captureToNewDocumentItem => 'New file';

  @override
  String get captureToExistingFileToBeChosen => 'Choose file…';

  @override
  String get snackbarMessageInvalidCaptureUri => 'Invalid capture URL';

  @override
  String get snackbarMessageBibliographiesNotFound =>
      'Keine Bibliografien gefunden';

  @override
  String get snackbarMessageCitationKeysNotFound =>
      'Zitatenschlüssel nicht gefunden';

  @override
  String get snackbarMessageCitationsNotFound => 'Zitate nicht gefunden';

  @override
  String snackbarMessageSomeCitationsNotFound(String citations) {
    return 'Zitate nicht gefunden: $citations';
  }

  @override
  String get errorCannotResolveRelativePath =>
      'Kann nicht relativen Pfad zu diesem Dokument lösen';

  @override
  String errorPathResolvedToNonFile(String path, String resolved) {
    return '$path gelöst zu einer nicht vorhandenen Datei: $resolved';
  }

  @override
  String errorUnknownType(Object type) {
    return 'Unbekannter Typ: $type';
  }

  @override
  String errorUnexpectedHttpResponse(Object response) {
    return 'Unerwartete HTTP-Antwort: $response';
  }

  @override
  String errorOrgParser(Object result) {
    return 'Parserfehler: $result';
  }

  @override
  String errorOrgExecution(Object message, String code) {
    return 'Fehler beim Ausführen vom unteren Code: $message\n\n$code';
  }

  @override
  String errorOrgTimeout(num timeout, String code) {
    final intl.NumberFormat timeoutNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String timeoutString = timeoutNumberFormat.format(timeout);

    return 'Durchführung vom unteren Code nach ${timeoutString}ms. unterbrochen\n\n$code';
  }

  @override
  String errorOrgArgument(Object item) {
    return 'Ungültiges Argument: $item';
  }

  @override
  String get errorDecryptionFailed => 'Entschlüsseln fehlgeschlagen';

  @override
  String errorLinkNotHandled(Object link) {
    return 'Konnte nicht Link Öffnen: “$link”';
  }

  @override
  String errorExternalIdNotFound(String id) {
    return 'Datei mit ID “$id” nicht gefunden';
  }

  @override
  String errorFileNamePrefixNotFound(String prefix) {
    return 'File with name prefix “$prefix” not found';
  }

  @override
  String errorSectionNotFound(String section) {
    return 'Teil nicht gefunden: $section';
  }

  @override
  String errorUnsupportedSearchOption(String option) {
    return 'Nicht unterstützte Suchoption: $option';
  }

  @override
  String errorSchedulingNotifications(Object message) {
    return 'Failed to schedule notifications: $message';
  }

  @override
  String errorUnsupportedLinkType(Object link) {
    return 'Unsupported link type: $link';
  }

  @override
  String errorUnsupportedDataSource(Object source) {
    return 'Unsupported data source: $source';
  }

  @override
  String get errorInvalidUrl => 'Invalid URL';

  @override
  String get errorUnknown => 'Unknown error';

  @override
  String get tooltipErrorDetails => 'View error details';

  @override
  String get editInsertedHeadline => '[Eingefügt durch Bearbeitung]';

  @override
  String get pasteImageContextMenuTitle => 'Paste image';

  @override
  String get pasteImageErrorNoFiles => 'Could not paste any images';

  @override
  String get tooltipApplyChanges => 'Apply changes';

  @override
  String get tooltipUndo => 'Undo';

  @override
  String get tooltipRedo => 'Redo';

  @override
  String get tooltipInsertPhoto => 'Insert photo';

  @override
  String get tooltipTakePhoto => 'Take photo';

  @override
  String get tooltipInsertHeadline => 'Insert headline';

  @override
  String get tooltipToggleUnorderedList => 'Toggle unordered list';

  @override
  String get tooltipToggleOrderedList => 'Toggle ordered list';

  @override
  String get tooltipDecreaseIndent => 'Decrease indent';

  @override
  String get tooltipIncreaseIndent => 'Increase indent';

  @override
  String get tooltipBold => 'Bold';

  @override
  String get tooltipItalic => 'Italic';

  @override
  String get tooltipUnderline => 'Underline';

  @override
  String get tooltipStrikethrough => 'Strikethrough';

  @override
  String get tooltipCode => 'Code style';

  @override
  String get tooltipInsertLink => 'Insert link';

  @override
  String get tooltipInsertDate => 'Insert date';

  @override
  String get tooltipSubscript => 'Subscript';

  @override
  String get tooltipSuperscript => 'Superscript';

  @override
  String get tooltipEncryptSection => 'Encrypt section';

  @override
  String tooltipKeywordChip(String keyword) {
    return '“$keyword” keyword';
  }

  @override
  String tooltipTagChip(String tag) {
    return '“$tag” tag';
  }

  @override
  String tooltipPriorityChip(String priority) {
    return '“$priority” priority';
  }

  @override
  String tooltipCustomFilterQueryChip(String query) {
    return 'Custom filter: $query';
  }

  @override
  String get donateItemTitle => 'Donate to support Orgro';

  @override
  String get donateItemSubtitle => 'Your support is appreciated!';

  @override
  String get entitlementsLoadingItem => 'Loading info...';

  @override
  String entitlementsFreeTrialItem(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName)
        .add_jm();
    final String dateString = dateDateFormat.format(date);

    return 'Your free trial ends at $dateString';
  }

  @override
  String get entitlementsTrialExpiredItem => 'Your free trial has ended';

  @override
  String entitlementsPurchaseItemTitle(String price) {
    return 'Purchase Orgro for $price (one-time payment)';
  }

  @override
  String get entitlementsPurchaseItemSubtitle =>
      'Unlock all features and support development';

  @override
  String get entitlementsRestorePurchasesItem => 'Restore purchases';

  @override
  String get entitlementsPurchasedItem => 'Purchased';

  @override
  String get entitlementsPurchasedItemSubtitle => 'Thank you for your support';

  @override
  String get entitlementsLegacyPurchaseItemSubtitle =>
      'Thank you for being a long-time supporter!';

  @override
  String get entitlementsLockedDialogTitle => 'Your free trial has ended';

  @override
  String get entitlementsLockedDialogMessage =>
      'To continue using Orgro, please purchase a license or restore your previous purchases.\n\nPurchasing a license is a one-time payment that unlocks all features.';

  @override
  String entitlementsLockedDialogActionPurchase(String price) {
    return 'Purchase ($price)';
  }

  @override
  String get entitlementsLockedDialogActionRestore => 'Restore';

  @override
  String get entitlementsLockedDialogActionMoreInfo => 'Learn more';
}

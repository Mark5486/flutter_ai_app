import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  String get appName;

  String get login;

  String get register;

  String get logout;

  String get email;

  String get password;

  String get confirmPassword;

  String get name;

  String get welcome;

  String get welcomeBack;

  String get fieldRequired;

  String get emailRequired;

  String get emailInvalid;

  String get passwordRequired;

  String get passwordTooShort;

  String get confirmPasswordRequired;

  String get passwordsMismatch;

  String get nameRequired;

  String get nameTooShort;

  String get loginSubtitle;

  String get registerTitle;

  String get registerSubtitle;

  String get orDivider;

  String get continueWithGoogle;

  String get noAccount;

  String get createAccountNow;

  String get haveAccount;

  String get loginNow;

  String get homeTitle;

  String get homeSubtitle;

  String get startChat;

  String get assistantName;

  String get onlineNow;

  String get previousChats;

  String get newChat;

  String get noPreviousChats;

  String get askAnything;

  String get chatEmptySubtitle;

  String get suggestionFlutter;

  String get suggestionStudyPlan;

  String get suggestionTechNews;

  String get messageEditedRegenerating;

  String loadOlderFailed(String error);

  String get editMessage;

  String get editMessageHint;

  String get cancel;

  String get save;

  String get showEditedText;

  String get showOriginalText;

  String get edited;

  String get editedVersion;

  String get sending;

  String get sendFailed;

  String get sent;

  String get retry;

  String get howDidYouThink;

  String get hideThinking;

  String get sources;

  String get sourceOpenFailed;

  String get voiceMessage;

  String get voiceMessageUnplayable;

  String get audioPlayFailed;

  String get send;

  String get inputHint;

  String get pickImage;

  String get pickDocument;

  String get attachImage;

  String get webSearchOn;

  String get webSearchOff;

  String get deepThinkOn;

  String get deepThinkOff;

  String get startRecording;

  String get stopRecording;

  String get uploadRecording;

  String get deleteRecording;

  String get transcribingRecording;

  String get chooseImagePrompt;

  String get uploadImage;

  String get settings;

  String get appearance;

  String get themeMode;

  String get themeSystem;

  String get themeLight;

  String get themeDark;

  String get language;

  String get account;

  String get languageArabic;

  String get languageEnglish;

  String get pageNotFound;

  String get searchChat;

  String get searchHint;

  String get searchPrompt;

  String get searchEmpty;

  String get shareReply;

  String get shareFailed;

  String get exportChat;

  String get exportFailed;

  String get quickSummarize;

  String get quickExplain;

  String get quickExamples;

  String get quickSteps;

  String get errServer;

  String get errNetwork;

  String get errCache;

  String get errAuth;

  String get errPermission;

  String get errFile;

  String get errAi;

  String get errUnknown;

  String get authInvalidEmail;

  String get authUserDisabled;

  String get authUserNotFound;

  String get authWrongCredentials;

  String get authEmailInUse;

  String get authWeakPassword;

  String get authTooManyRequests;

  String get authCheckConnection;

  String get authGenericError;

  String get imageReadSelectedFailed;

  String get imageUnsupportedFormat;

  String get imageReadFailed;

  String imageTooLarge(int mb);

  String get audioBrowserReadFailed;

  String get audioAlreadyRecording;

  String get audioNoRecording;

  String get audioTooLarge;

  String get audioEmptyUpload;

  String get audioTooLong;

  String get audioLoginToUpload;

  String get transcribeNotConfigured;

  String get transcribeLoginRequired;

  String get sessionVerifyFailed;

  String get transcribeFailed;

  String get transcribeInvalidResponse;

  String get transcribeNoSpeech;

  String get guestName;

  String get authServerConnection;

  String get authGoogleError;

  String get authLoginProcessError;

  String get authEmailInUseLong;

  String get authWeakPasswordLong;

  String get authNoAccountForEmail;

  String get authGoogleCancelled;

  String get authGoogleUnavailable;

  String get authCheckConnectionRetry;

  String get photoTitle;

  String get changePhoto;

  String get photoUpdated;

  String get photoUpdateFailed;

  String get photoTooLarge;

  String get photoUnsupportedType;

  String get chatLoginRequired;

  String get messageNotFound;

  String get editOwnOnly;

  String get retryUserOnly;

  String get sessionExpired;

  String assistantReplyFailed(int code);

  String get serverResponseInvalid;

  String get aiResponseEmpty;

  String get imageTooLargeAfterCompress;

  String get imageReloadFailed;

  String get invalidChatId;

  String get cannotSendEmpty;

  String messageTooLong(int max);

  String get invalidEditData;

  String get cannotSaveEmpty;

  String get invalidRetryData;

  String get exportYou;

  String get exportAssistant;

  String exportMessageCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'AI Smart Assistant'**
  String get appName;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get name;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsMismatch;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'That name is too short'**
  String get nameTooShort;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep using your assistant'**
  String get loginSubtitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account to use the assistant'**
  String get registerSubtitle;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccount;

  /// No description provided for @createAccountNow.
  ///
  /// In en, this message translates to:
  /// **'Create one now'**
  String get createAccountNow;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get haveAccount;

  /// No description provided for @loginNow.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginNow;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to your assistant'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask, upload a photo or send a voice note, and get an answer in seconds'**
  String get homeSubtitle;

  /// No description provided for @startChat.
  ///
  /// In en, this message translates to:
  /// **'Start chatting'**
  String get startChat;

  /// No description provided for @assistantName.
  ///
  /// In en, this message translates to:
  /// **'Your assistant'**
  String get assistantName;

  /// No description provided for @onlineNow.
  ///
  /// In en, this message translates to:
  /// **'Online now'**
  String get onlineNow;

  /// No description provided for @previousChats.
  ///
  /// In en, this message translates to:
  /// **'Previous chats'**
  String get previousChats;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @noPreviousChats.
  ///
  /// In en, this message translates to:
  /// **'No previous chats yet'**
  String get noPreviousChats;

  /// No description provided for @askAnything.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything'**
  String get askAnything;

  /// No description provided for @chatEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Text, a photo or your voice, and the answer lands in seconds'**
  String get chatEmptySubtitle;

  /// No description provided for @suggestionFlutter.
  ///
  /// In en, this message translates to:
  /// **'Explain Flutter in three points'**
  String get suggestionFlutter;

  /// No description provided for @suggestionStudyPlan.
  ///
  /// In en, this message translates to:
  /// **'Write me a weekly study plan'**
  String get suggestionStudyPlan;

  /// No description provided for @suggestionTechNews.
  ///
  /// In en, this message translates to:
  /// **'Summarize the latest tech news'**
  String get suggestionTechNews;

  /// No description provided for @messageEditedRegenerating.
  ///
  /// In en, this message translates to:
  /// **'Message edited, generating a new reply...'**
  String get messageEditedRegenerating;

  /// No description provided for @loadOlderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load older messages: {error}'**
  String loadOlderFailed(String error);

  /// No description provided for @editMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get editMessage;

  /// No description provided for @editMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Write the new text...'**
  String get editMessageHint;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @showEditedText.
  ///
  /// In en, this message translates to:
  /// **'Show edited text'**
  String get showEditedText;

  /// No description provided for @showOriginalText.
  ///
  /// In en, this message translates to:
  /// **'Show original text'**
  String get showOriginalText;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get edited;

  /// No description provided for @editedVersion.
  ///
  /// In en, this message translates to:
  /// **'edited version'**
  String get editedVersion;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get sending;

  /// No description provided for @sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send'**
  String get sendFailed;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @howDidYouThink.
  ///
  /// In en, this message translates to:
  /// **'How did you think?'**
  String get howDidYouThink;

  /// No description provided for @hideThinking.
  ///
  /// In en, this message translates to:
  /// **'Hide thinking'**
  String get hideThinking;

  /// No description provided for @sources.
  ///
  /// In en, this message translates to:
  /// **'Sources:'**
  String get sources;

  /// No description provided for @sourceOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the source.'**
  String get sourceOpenFailed;

  /// No description provided for @voiceMessage.
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get voiceMessage;

  /// No description provided for @voiceMessageUnplayable.
  ///
  /// In en, this message translates to:
  /// **'Voice message (cannot play)'**
  String get voiceMessageUnplayable;

  /// No description provided for @audioPlayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play this voice message.'**
  String get audioPlayFailed;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @inputHint.
  ///
  /// In en, this message translates to:
  /// **'Type your message here...'**
  String get inputHint;

  /// No description provided for @pickImage.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get pickImage;

  /// No description provided for @pickDocument.
  ///
  /// In en, this message translates to:
  /// **'Choose a document'**
  String get pickDocument;

  /// No description provided for @attachImage.
  ///
  /// In en, this message translates to:
  /// **'Attach a photo'**
  String get attachImage;

  /// No description provided for @webSearchOn.
  ///
  /// In en, this message translates to:
  /// **'Web search (on)'**
  String get webSearchOn;

  /// No description provided for @webSearchOff.
  ///
  /// In en, this message translates to:
  /// **'Web search'**
  String get webSearchOff;

  /// No description provided for @deepThinkOn.
  ///
  /// In en, this message translates to:
  /// **'Deep thinking (on)'**
  String get deepThinkOn;

  /// No description provided for @deepThinkOff.
  ///
  /// In en, this message translates to:
  /// **'Deep thinking'**
  String get deepThinkOff;

  /// No description provided for @startRecording.
  ///
  /// In en, this message translates to:
  /// **'Record a voice message'**
  String get startRecording;

  /// No description provided for @stopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get stopRecording;

  /// No description provided for @uploadRecording.
  ///
  /// In en, this message translates to:
  /// **'Upload recording'**
  String get uploadRecording;

  /// No description provided for @deleteRecording.
  ///
  /// In en, this message translates to:
  /// **'Delete the recording'**
  String get deleteRecording;

  /// No description provided for @transcribingRecording.
  ///
  /// In en, this message translates to:
  /// **'Transcribing and uploading the recording...'**
  String get transcribingRecording;

  /// No description provided for @chooseImagePrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo to preview it here'**
  String get chooseImagePrompt;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload photo'**
  String get uploadImage;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Match the system'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @searchChat.
  ///
  /// In en, this message translates to:
  /// **'Search this chat'**
  String get searchChat;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search this chat...'**
  String get searchHint;

  /// No description provided for @searchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type a word to search this conversation.'**
  String get searchPrompt;

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this conversation matches that.'**
  String get searchEmpty;

  /// No description provided for @shareReply.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareReply;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t build the image.'**
  String get shareFailed;

  /// No description provided for @exportChat.
  ///
  /// In en, this message translates to:
  /// **'Export conversation'**
  String get exportChat;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export this conversation.'**
  String get exportFailed;

  /// No description provided for @quickSummarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize this'**
  String get quickSummarize;

  /// No description provided for @quickExplain.
  ///
  /// In en, this message translates to:
  /// **'Explain it simpler'**
  String get quickExplain;

  /// No description provided for @quickExamples.
  ///
  /// In en, this message translates to:
  /// **'Give me examples'**
  String get quickExamples;

  /// No description provided for @quickSteps.
  ///
  /// In en, this message translates to:
  /// **'Break it into steps'**
  String get quickSteps;

  /// No description provided for @errServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server'**
  String get errServer;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get errNetwork;

  /// No description provided for @errCache.
  ///
  /// In en, this message translates to:
  /// **'Local storage error'**
  String get errCache;

  /// No description provided for @errAuth.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed'**
  String get errAuth;

  /// No description provided for @errPermission.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have the required permission'**
  String get errPermission;

  /// No description provided for @errFile.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while handling the file'**
  String get errFile;

  /// No description provided for @errAi.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while contacting the AI'**
  String get errAi;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get errUnknown;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address is not valid'**
  String get authInvalidEmail;

  /// No description provided for @authUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled'**
  String get authUserDisabled;

  /// No description provided for @authUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get authUserNotFound;

  /// No description provided for @authWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password'**
  String get authWrongCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already in use'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak'**
  String get authWeakPassword;

  /// No description provided for @authTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts, try again later'**
  String get authTooManyRequests;

  /// No description provided for @authCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection'**
  String get authCheckConnection;

  /// No description provided for @authGenericError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during authentication'**
  String get authGenericError;

  /// No description provided for @imageReadSelectedFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the selected photo.'**
  String get imageReadSelectedFailed;

  /// No description provided for @imageUnsupportedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported image format. Only JPEG, PNG or WebP are allowed.'**
  String get imageUnsupportedFormat;

  /// No description provided for @imageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the image data.'**
  String get imageReadFailed;

  /// No description provided for @imageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is larger than the {mb} MB limit.'**
  String imageTooLarge(int mb);

  /// No description provided for @audioBrowserReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the recording from the browser.'**
  String get audioBrowserReadFailed;

  /// No description provided for @audioAlreadyRecording.
  ///
  /// In en, this message translates to:
  /// **'A recording is already in progress.'**
  String get audioAlreadyRecording;

  /// No description provided for @audioNoRecording.
  ///
  /// In en, this message translates to:
  /// **'There is no recording to stop.'**
  String get audioNoRecording;

  /// No description provided for @audioTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The recording is larger than the 20 MB limit.'**
  String get audioTooLarge;

  /// No description provided for @audioEmptyUpload.
  ///
  /// In en, this message translates to:
  /// **'An empty recording can\'t be uploaded.'**
  String get audioEmptyUpload;

  /// No description provided for @audioTooLong.
  ///
  /// In en, this message translates to:
  /// **'The recording is longer than allowed (about a minute and a half). Record a shorter voice message.'**
  String get audioTooLong;

  /// No description provided for @audioLoginToUpload.
  ///
  /// In en, this message translates to:
  /// **'You must sign in to upload the recording.'**
  String get audioLoginToUpload;

  /// No description provided for @transcribeNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The transcription service URL isn\'t configured yet.'**
  String get transcribeNotConfigured;

  /// No description provided for @transcribeLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'You must sign in to transcribe audio.'**
  String get transcribeLoginRequired;

  /// No description provided for @sessionVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t verify your sign-in session.'**
  String get sessionVerifyFailed;

  /// No description provided for @transcribeFailed.
  ///
  /// In en, this message translates to:
  /// **'Transcribing the recording failed.'**
  String get transcribeFailed;

  /// No description provided for @transcribeInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The transcription response is invalid.'**
  String get transcribeInvalidResponse;

  /// No description provided for @transcribeNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'No speech was recognized in the recording.'**
  String get transcribeNoSpeech;

  /// No description provided for @guestName.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guestName;

  /// No description provided for @authServerConnection.
  ///
  /// In en, this message translates to:
  /// **'Server connection error'**
  String get authServerConnection;

  /// No description provided for @authGoogleError.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in error'**
  String get authGoogleError;

  /// No description provided for @authLoginProcessError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during sign-in'**
  String get authLoginProcessError;

  /// No description provided for @authEmailInUseLong.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered to another account'**
  String get authEmailInUseLong;

  /// No description provided for @authWeakPasswordLong.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak, choose a stronger one'**
  String get authWeakPasswordLong;

  /// No description provided for @authNoAccountForEmail.
  ///
  /// In en, this message translates to:
  /// **'No account was found for this email'**
  String get authNoAccountForEmail;

  /// No description provided for @authGoogleCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled'**
  String get authGoogleCancelled;

  /// No description provided for @authGoogleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in isn\'t available on this device or in this build. Use email and password instead.'**
  String get authGoogleUnavailable;

  /// No description provided for @authCheckConnectionRetry.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again'**
  String get authCheckConnectionRetry;

  /// No description provided for @photoTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photoTitle;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated.'**
  String get photoUpdated;

  /// No description provided for @photoUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your photo. Check your connection and try again.'**
  String get photoUpdateFailed;

  /// No description provided for @photoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That image is too big to use. Pick a smaller one.'**
  String get photoTooLarge;

  /// No description provided for @photoUnsupportedType.
  ///
  /// In en, this message translates to:
  /// **'That image format isn\'t supported. Try a JPG or PNG.'**
  String get photoUnsupportedType;

  /// No description provided for @chatLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'You must sign in to use the chat.'**
  String get chatLoginRequired;

  /// No description provided for @messageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Message not found.'**
  String get messageNotFound;

  /// No description provided for @editOwnOnly.
  ///
  /// In en, this message translates to:
  /// **'You can only edit your own messages.'**
  String get editOwnOnly;

  /// No description provided for @retryUserOnly.
  ///
  /// In en, this message translates to:
  /// **'Only user messages can be retried.'**
  String get retryUserOnly;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in session expired. Sign in again.'**
  String get sessionExpired;

  /// No description provided for @assistantReplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get a reply from the assistant (code {code}).'**
  String assistantReplyFailed(int code);

  /// No description provided for @serverResponseInvalid.
  ///
  /// In en, this message translates to:
  /// **'The server response is invalid.'**
  String get serverResponseInvalid;

  /// No description provided for @aiResponseEmpty.
  ///
  /// In en, this message translates to:
  /// **'The AI response was empty.'**
  String get aiResponseEmpty;

  /// No description provided for @imageTooLargeAfterCompress.
  ///
  /// In en, this message translates to:
  /// **'The image is still too large after compression. Try a smaller one.'**
  String get imageTooLargeAfterCompress;

  /// No description provided for @imageReloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the image to retry.'**
  String get imageReloadFailed;

  /// No description provided for @invalidChatId.
  ///
  /// In en, this message translates to:
  /// **'The chat id is not valid'**
  String get invalidChatId;

  /// No description provided for @cannotSendEmpty.
  ///
  /// In en, this message translates to:
  /// **'Can\'t send an empty message'**
  String get cannotSendEmpty;

  /// No description provided for @messageTooLong.
  ///
  /// In en, this message translates to:
  /// **'The message is too long. The limit is {max} characters.'**
  String messageTooLong(int max);

  /// No description provided for @invalidEditData.
  ///
  /// In en, this message translates to:
  /// **'The edit data is not valid'**
  String get invalidEditData;

  /// No description provided for @cannotSaveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Can\'t save an empty message'**
  String get cannotSaveEmpty;

  /// No description provided for @invalidRetryData.
  ///
  /// In en, this message translates to:
  /// **'The retry data is not valid'**
  String get invalidRetryData;

  /// No description provided for @exportYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get exportYou;

  /// No description provided for @exportAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get exportAssistant;

  /// No description provided for @exportMessageCount.
  ///
  /// In en, this message translates to:
  /// **'{count} messages'**
  String exportMessageCount(int count);

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and everything in it: your chats, your messages, your photos and your voice notes. It can\'t be undone.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to confirm.'**
  String get deleteAccountPasswordPrompt;

  /// No description provided for @deleteAccountDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account...'**
  String get deleteAccountDeleting;

  /// No description provided for @deleteAccountDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get deleteAccountDoneTitle;

  /// No description provided for @deleteAccountDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your chats, messages, photos and voice notes are gone. You can create a new account any time.'**
  String get deleteAccountDoneBody;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @authReauthRequired.
  ///
  /// In en, this message translates to:
  /// **'For your security, sign in again before deleting your account.'**
  String get authReauthRequired;

  /// No description provided for @reportReply.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportReply;

  /// No description provided for @reportedAlready.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get reportedAlready;

  /// No description provided for @reportSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this reply'**
  String get reportSheetTitle;

  /// No description provided for @reportSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us what\'s wrong with this reply. The reply text and anything you write here are sent to us for review.'**
  String get reportSheetSubtitle;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment or bullying'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonHate.
  ///
  /// In en, this message translates to:
  /// **'Hate speech'**
  String get reportReasonHate;

  /// No description provided for @reportReasonSexual.
  ///
  /// In en, this message translates to:
  /// **'Sexual or inappropriate content'**
  String get reportReasonSexual;

  /// No description provided for @reportReasonViolence.
  ///
  /// In en, this message translates to:
  /// **'Violence or threats'**
  String get reportReasonViolence;

  /// No description provided for @reportReasonSelfHarm.
  ///
  /// In en, this message translates to:
  /// **'Self-harm'**
  String get reportReasonSelfHarm;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportReasonOther;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'More details (optional)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Anything that helps us review this reply...'**
  String get reportDetailsHint;

  /// No description provided for @reportSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent. Thanks for flagging it.'**
  String get reportSent;

  /// No description provided for @reportLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to send a report.'**
  String get reportLoginRequired;

  /// No description provided for @reportEmptyReply.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing in this reply to report.'**
  String get reportEmptyReply;

  /// No description provided for @reportNoteTooLong.
  ///
  /// In en, this message translates to:
  /// **'The note is too long. The limit is {max} characters.'**
  String reportNoteTooLong(int max);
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
  // Lookup logic when only language code is specified.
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

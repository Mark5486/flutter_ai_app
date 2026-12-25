// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'AI Smart Assistant';

  @override
  String get login => 'Sign in';

  @override
  String get register => 'Create account';

  @override
  String get logout => 'Sign out';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get name => 'Full name';

  @override
  String get welcome => 'Welcome';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get confirmPasswordRequired => 'Please confirm your password';

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get nameTooShort => 'That name is too short';

  @override
  String get loginSubtitle => 'Sign in to keep using your assistant';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Create an account to use the assistant';

  @override
  String get orDivider => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get noAccount => 'Don\'t have an account? ';

  @override
  String get createAccountNow => 'Create one now';

  @override
  String get haveAccount => 'Already have an account? ';

  @override
  String get loginNow => 'Sign in';

  @override
  String get homeTitle => 'Welcome to your assistant';

  @override
  String get homeSubtitle =>
      'Ask, upload a photo or send a voice note, and get an answer in seconds';

  @override
  String get startChat => 'Start chatting';

  @override
  String get assistantName => 'Your assistant';

  @override
  String get onlineNow => 'Online now';

  @override
  String get previousChats => 'Previous chats';

  @override
  String get newChat => 'New chat';

  @override
  String get noPreviousChats => 'No previous chats yet';

  @override
  String get askAnything => 'Ask me anything';

  @override
  String get chatEmptySubtitle =>
      'Text, a photo or your voice, and the answer lands in seconds';

  @override
  String get suggestionFlutter => 'Explain Flutter in three points';

  @override
  String get suggestionStudyPlan => 'Write me a weekly study plan';

  @override
  String get suggestionTechNews => 'Summarize the latest tech news';

  @override
  String get messageEditedRegenerating =>
      'Message edited, generating a new reply...';

  @override
  String loadOlderFailed(String error) {
    return 'Could not load older messages: $error';
  }

  @override
  String get editMessage => 'Edit message';

  @override
  String get editMessageHint => 'Write the new text...';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get showEditedText => 'Show edited text';

  @override
  String get showOriginalText => 'Show original text';

  @override
  String get edited => 'edited';

  @override
  String get editedVersion => 'edited version';

  @override
  String get sending => 'Sending';

  @override
  String get sendFailed => 'Failed to send';

  @override
  String get sent => 'Sent';

  @override
  String get retry => 'Retry';

  @override
  String get howDidYouThink => 'How did you think?';

  @override
  String get hideThinking => 'Hide thinking';

  @override
  String get sources => 'Sources:';

  @override
  String get sourceOpenFailed => 'Could not open the source.';

  @override
  String get voiceMessage => 'Voice message';

  @override
  String get voiceMessageUnplayable => 'Voice message (cannot play)';

  @override
  String get audioPlayFailed => 'Could not play this voice message.';

  @override
  String get send => 'Send';

  @override
  String get inputHint => 'Type your message here...';

  @override
  String get pickImage => 'Choose a photo';

  @override
  String get pickDocument => 'Choose a document';

  @override
  String get attachImage => 'Attach a photo';

  @override
  String get webSearchOn => 'Web search (on)';

  @override
  String get webSearchOff => 'Web search';

  @override
  String get deepThinkOn => 'Deep thinking (on)';

  @override
  String get deepThinkOff => 'Deep thinking';

  @override
  String get startRecording => 'Record a voice message';

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get uploadRecording => 'Upload recording';

  @override
  String get deleteRecording => 'Delete the recording';

  @override
  String get transcribingRecording =>
      'Transcribing and uploading the recording...';

  @override
  String get chooseImagePrompt => 'Choose a photo to preview it here';

  @override
  String get uploadImage => 'Upload photo';

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeSystem => 'Match the system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get account => 'Account';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageEnglish => 'English';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get searchChat => 'Search this chat';

  @override
  String get searchHint => 'Search this chat...';

  @override
  String get searchPrompt => 'Type a word to search this conversation.';

  @override
  String get searchEmpty => 'Nothing in this conversation matches that.';

  @override
  String get shareReply => 'Share';

  @override
  String get shareFailed => 'Couldn\'t build the image.';

  @override
  String get exportChat => 'Export conversation';

  @override
  String get exportFailed => 'Couldn\'t export this conversation.';

  @override
  String get quickSummarize => 'Summarize this';

  @override
  String get quickExplain => 'Explain it simpler';

  @override
  String get quickExamples => 'Give me examples';

  @override
  String get quickSteps => 'Break it into steps';

  @override
  String get errServer => 'Something went wrong on the server';

  @override
  String get errNetwork => 'No internet connection';

  @override
  String get errCache => 'Local storage error';

  @override
  String get errAuth => 'Sign-in failed';

  @override
  String get errPermission => 'You don\'t have the required permission';

  @override
  String get errFile => 'Something went wrong while handling the file';

  @override
  String get errAi => 'Something went wrong while contacting the AI';

  @override
  String get errUnknown => 'An unexpected error occurred';

  @override
  String get authInvalidEmail => 'The email address is not valid';

  @override
  String get authUserDisabled => 'This account has been disabled';

  @override
  String get authUserNotFound => 'User not found';

  @override
  String get authWrongCredentials => 'Incorrect email or password';

  @override
  String get authEmailInUse => 'This email is already in use';

  @override
  String get authWeakPassword => 'The password is too weak';

  @override
  String get authTooManyRequests => 'Too many attempts, try again later';

  @override
  String get authCheckConnection => 'Check your internet connection';

  @override
  String get authGenericError => 'An error occurred during authentication';

  @override
  String get imageReadSelectedFailed => 'Couldn\'t read the selected photo.';

  @override
  String get imageUnsupportedFormat =>
      'Unsupported image format. Only JPEG, PNG or WebP are allowed.';

  @override
  String get imageReadFailed => 'Couldn\'t read the image data.';

  @override
  String imageTooLarge(int mb) {
    return 'The image is larger than the $mb MB limit.';
  }

  @override
  String get audioBrowserReadFailed =>
      'Couldn\'t read the recording from the browser.';

  @override
  String get audioAlreadyRecording => 'A recording is already in progress.';

  @override
  String get audioNoRecording => 'There is no recording to stop.';

  @override
  String get audioTooLarge => 'The recording is larger than the 20 MB limit.';

  @override
  String get audioEmptyUpload => 'An empty recording can\'t be uploaded.';

  @override
  String get audioTooLong =>
      'The recording is longer than allowed (about a minute and a half). Record a shorter voice message.';

  @override
  String get audioLoginToUpload => 'You must sign in to upload the recording.';

  @override
  String get transcribeNotConfigured =>
      'The transcription service URL isn\'t configured yet.';

  @override
  String get transcribeLoginRequired => 'You must sign in to transcribe audio.';

  @override
  String get sessionVerifyFailed => 'Couldn\'t verify your sign-in session.';

  @override
  String get transcribeFailed => 'Transcribing the recording failed.';

  @override
  String get transcribeInvalidResponse =>
      'The transcription response is invalid.';

  @override
  String get transcribeNoSpeech => 'No speech was recognized in the recording.';

  @override
  String get guestName => 'Guest';

  @override
  String get authServerConnection => 'Server connection error';

  @override
  String get authGoogleError => 'Google sign-in error';

  @override
  String get authLoginProcessError => 'An error occurred during sign-in';

  @override
  String get authEmailInUseLong =>
      'This email is already registered to another account';

  @override
  String get authWeakPasswordLong =>
      'The password is too weak, choose a stronger one';

  @override
  String get authNoAccountForEmail => 'No account was found for this email';

  @override
  String get authGoogleCancelled => 'Google sign-in was cancelled';

  @override
  String get authGoogleUnavailable =>
      'Google sign-in isn\'t available on this device or in this build. Use email and password instead.';

  @override
  String get authCheckConnectionRetry =>
      'Check your internet connection and try again';

  @override
  String get photoTitle => 'Photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get photoUpdated => 'Profile photo updated.';

  @override
  String get photoUpdateFailed =>
      'Couldn\'t update your photo. Check your connection and try again.';

  @override
  String get photoTooLarge =>
      'That image is too big to use. Pick a smaller one.';

  @override
  String get photoUnsupportedType =>
      'That image format isn\'t supported. Try a JPG or PNG.';

  @override
  String get chatLoginRequired => 'You must sign in to use the chat.';

  @override
  String get messageNotFound => 'Message not found.';

  @override
  String get editOwnOnly => 'You can only edit your own messages.';

  @override
  String get retryUserOnly => 'Only user messages can be retried.';

  @override
  String get sessionExpired => 'Your sign-in session expired. Sign in again.';

  @override
  String assistantReplyFailed(int code) {
    return 'Couldn\'t get a reply from the assistant (code $code).';
  }

  @override
  String get serverResponseInvalid => 'The server response is invalid.';

  @override
  String get aiResponseEmpty => 'The AI response was empty.';

  @override
  String get imageTooLargeAfterCompress =>
      'The image is still too large after compression. Try a smaller one.';

  @override
  String get imageReloadFailed => 'Couldn\'t load the image to retry.';

  @override
  String get invalidChatId => 'The chat id is not valid';

  @override
  String get cannotSendEmpty => 'Can\'t send an empty message';

  @override
  String messageTooLong(int max) {
    return 'The message is too long. The limit is $max characters.';
  }

  @override
  String get invalidEditData => 'The edit data is not valid';

  @override
  String get cannotSaveEmpty => 'Can\'t save an empty message';

  @override
  String get invalidRetryData => 'The retry data is not valid';

  @override
  String get exportYou => 'You';

  @override
  String get exportAssistant => 'Assistant';

  @override
  String exportMessageCount(int count) {
    return '$count messages';
  }

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'This permanently deletes your account and everything in it: your chats, your messages, your photos and your voice notes. It can\'t be undone.';

  @override
  String get deleteAccountConfirm => 'Delete forever';

  @override
  String get deleteAccountPasswordPrompt => 'Enter your password to confirm.';

  @override
  String get deleteAccountDeleting => 'Deleting your account...';

  @override
  String get deleteAccountDoneTitle => 'Your account has been deleted';

  @override
  String get deleteAccountDoneBody =>
      'Your chats, messages, photos and voice notes are gone. You can create a new account any time.';

  @override
  String get done => 'Done';

  @override
  String get authReauthRequired =>
      'For your security, sign in again before deleting your account.';

  @override
  String get reportReply => 'Report';

  @override
  String get reportedAlready => 'Reported';

  @override
  String get reportSheetTitle => 'Report this reply';

  @override
  String get reportSheetSubtitle =>
      'Tell us what\'s wrong with this reply. The reply text and anything you write here are sent to us for review.';

  @override
  String get reportReasonHarassment => 'Harassment or bullying';

  @override
  String get reportReasonHate => 'Hate speech';

  @override
  String get reportReasonSexual => 'Sexual or inappropriate content';

  @override
  String get reportReasonViolence => 'Violence or threats';

  @override
  String get reportReasonSelfHarm => 'Self-harm';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportDetailsLabel => 'More details (optional)';

  @override
  String get reportDetailsHint => 'Anything that helps us review this reply...';

  @override
  String get reportSend => 'Send report';

  @override
  String get reportSent => 'Report sent. Thanks for flagging it.';

  @override
  String get reportLoginRequired => 'Sign in to send a report.';

  @override
  String get reportEmptyReply => 'There\'s nothing in this reply to report.';

  @override
  String reportNoteTooLong(int max) {
    return 'The note is too long. The limit is $max characters.';
  }
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'مساعد ذكي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get name => 'الاسم الكامل';

  @override
  String get welcome => 'أهلاً بك';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get emailInvalid => 'صيغة البريد الإلكتروني غير صحيحة';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordTooShort => 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';

  @override
  String get confirmPasswordRequired => 'تأكيد كلمة المرور مطلوب';

  @override
  String get passwordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get nameTooShort => 'الاسم قصير جدًا';

  @override
  String get loginSubtitle => 'سجل دخولك لمتابعة استخدام المساعد الذكي';

  @override
  String get registerTitle => 'إنشاء حساب جديد';

  @override
  String get registerSubtitle =>
      'قم بإنشاء حسابك للاستفادة من مميزات الذكاء الاصطناعي';

  @override
  String get orDivider => 'أو';

  @override
  String get continueWithGoogle => 'تسجيل بواسطة Google';

  @override
  String get noAccount => 'ليس لديك حساب؟ ';

  @override
  String get createAccountNow => 'أنشئ حساباً الآن';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get loginNow => 'سجل الدخول';

  @override
  String get homeTitle => 'أهلاً بك في مساعدك الذكي';

  @override
  String get homeSubtitle =>
      'اسأل، ارفع صور، ابعت صوت — والذكاء الاصطناعي يجاوبك';

  @override
  String get startChat => 'ابدأ المحادثة';

  @override
  String get assistantName => 'مساعدك الذكي';

  @override
  String get onlineNow => 'متصل الآن';

  @override
  String get previousChats => 'المحادثات السابقة';

  @override
  String get newChat => 'محادثة جديدة';

  @override
  String get noPreviousChats => 'لا توجد محادثات سابقة';

  @override
  String get askAnything => 'اسألني أي حاجة';

  @override
  String get chatEmptySubtitle => 'نص، صورة، أو صوت — وردّي يوصلك في ثواني';

  @override
  String get suggestionFlutter => 'اشرح لي Flutter في ثلاث نقاط';

  @override
  String get suggestionStudyPlan => 'اكتب لي خطة مذاكرة أسبوعية';

  @override
  String get suggestionTechNews => 'لخّص لي آخر أخبار التقنية';

  @override
  String get messageEditedRegenerating =>
      'تم تعديل الرسالة، جارٍ توليد رد جديد...';

  @override
  String loadOlderFailed(String error) {
    return 'تعذر تحميل رسائل أقدم: $error';
  }

  @override
  String get editMessage => 'تعديل الرسالة';

  @override
  String get editMessageHint => 'اكتب النص الجديد...';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get showEditedText => 'عرض النص المعدّل';

  @override
  String get showOriginalText => 'عرض النص الأصلي';

  @override
  String get edited => 'معدّلة';

  @override
  String get editedVersion => 'المعدّلة';

  @override
  String get sending => 'جارٍ الإرسال';

  @override
  String get sendFailed => 'فشل الإرسال';

  @override
  String get sent => 'تم الإرسال';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get howDidYouThink => 'كيف فكرت؟';

  @override
  String get hideThinking => 'إخفاء التفكير';

  @override
  String get sources => 'المصادر:';

  @override
  String get sourceOpenFailed => 'تعذّر فتح المصدر.';

  @override
  String get voiceMessage => 'رسالة صوتية';

  @override
  String get voiceMessageUnplayable => 'رسالة صوتية (تعذّر التشغيل)';

  @override
  String get audioPlayFailed => 'تعذّر تشغيل هذه الرسالة الصوتية.';

  @override
  String get send => 'إرسال';

  @override
  String get inputHint => 'اكتب رسالتك هنا...';

  @override
  String get pickImage => 'اختيار صورة';

  @override
  String get pickDocument => 'اختيار مستند';

  @override
  String get attachImage => 'إرفاق صورة';

  @override
  String get webSearchOn => 'البحث في الإنترنت (مفعّل)';

  @override
  String get webSearchOff => 'البحث في الإنترنت';

  @override
  String get deepThinkOn => 'وضع التفكير العميق (مفعّل)';

  @override
  String get deepThinkOff => 'وضع التفكير العميق';

  @override
  String get startRecording => 'تسجيل رسالة صوتية';

  @override
  String get stopRecording => 'إيقاف التسجيل';

  @override
  String get uploadRecording => 'رفع التسجيل';

  @override
  String get deleteRecording => 'حذف التسجيل الصوتي';

  @override
  String get transcribingRecording => 'جارٍ تفريغ التسجيل الصوتي ورفعه...';

  @override
  String get chooseImagePrompt => 'قم باختيار صورة لعرضها هنا';

  @override
  String get uploadImage => 'رفع صورة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeMode => 'الثيم';

  @override
  String get themeSystem => 'زي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'غامق';

  @override
  String get language => 'اللغة';

  @override
  String get account => 'الحساب';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get searchChat => 'ابحث في المحادثة';

  @override
  String get searchHint => 'ابحث في المحادثة...';

  @override
  String get searchPrompt => 'اكتب كلمة عشان ندوّر في المحادثة.';

  @override
  String get searchEmpty => 'مفيش حاجة في المحادثة بالكلمة دي.';

  @override
  String get shareReply => 'مشاركة';

  @override
  String get shareFailed => 'مقدرتش أعمل الصورة.';

  @override
  String get exportChat => 'تصدير المحادثة';

  @override
  String get exportFailed => 'مقدرتش أصدّر المحادثة.';

  @override
  String get quickSummarize => 'لخّصلي';

  @override
  String get quickExplain => 'اشرح أبسط';

  @override
  String get quickExamples => 'هات أمثلة';

  @override
  String get quickSteps => 'قسّمها خطوات';

  @override
  String get errServer => 'حدث خطأ في الخادم';

  @override
  String get errNetwork => 'لا يوجد اتصال بالإنترنت';

  @override
  String get errCache => 'حدث خطأ في التخزين المحلي';

  @override
  String get errAuth => 'فشل تسجيل الدخول';

  @override
  String get errPermission => 'ليس لديك الصلاحية المطلوبة';

  @override
  String get errFile => 'حدث خطأ أثناء التعامل مع الملف';

  @override
  String get errAi => 'حدث خطأ أثناء التواصل مع الذكاء الاصطناعي';

  @override
  String get errUnknown => 'حدث خطأ غير متوقع';

  @override
  String get authInvalidEmail => 'البريد الإلكتروني غير صحيح';

  @override
  String get authUserDisabled => 'تم تعطيل هذا الحساب';

  @override
  String get authUserNotFound => 'المستخدم غير موجود';

  @override
  String get authWrongCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get authEmailInUse => 'البريد الإلكتروني مستخدم بالفعل';

  @override
  String get authWeakPassword => 'كلمة المرور ضعيفة';

  @override
  String get authTooManyRequests =>
      'تم إجراء محاولات كثيرة، حاول مرة أخرى لاحقًا';

  @override
  String get authCheckConnection => 'تحقق من اتصال الإنترنت';

  @override
  String get authGenericError => 'حدث خطأ أثناء المصادقة';

  @override
  String get imageReadSelectedFailed => 'تعذر قراءة بيانات الصورة المختارة.';

  @override
  String get imageUnsupportedFormat =>
      'صيغة الصورة غير مدعومة. المسموح: JPEG أو PNG أو WebP فقط.';

  @override
  String get imageReadFailed => 'تعذر قراءة بيانات الصورة.';

  @override
  String imageTooLarge(int mb) {
    return 'حجم الصورة أكبر من الحد المسموح ($mb ميجابايت).';
  }

  @override
  String get audioBrowserReadFailed => 'تعذر قراءة التسجيل الصوتي من المتصفح.';

  @override
  String get audioAlreadyRecording => 'يوجد تسجيل قيد التشغيل بالفعل.';

  @override
  String get audioNoRecording => 'لا يوجد تسجيل لإيقافه.';

  @override
  String get audioTooLarge => 'حجم التسجيل أكبر من الحد المسموح (20 ميجابايت).';

  @override
  String get audioEmptyUpload => 'لا يمكن رفع تسجيل فارغ.';

  @override
  String get audioTooLong =>
      'التسجيل أطول من الحد المسموح (حوالي دقيقة ونصف). سجّل رسالة صوتية أقصر.';

  @override
  String get audioLoginToUpload => 'يجب تسجيل الدخول لرفع التسجيل.';

  @override
  String get transcribeNotConfigured =>
      'لم يتم إعداد رابط خدمة تفريغ الصوت بعد.';

  @override
  String get transcribeLoginRequired => 'يجب تسجيل الدخول لتفريغ الصوت.';

  @override
  String get sessionVerifyFailed => 'تعذر التحقق من جلسة تسجيل الدخول.';

  @override
  String get transcribeFailed => 'فشل تفريغ التسجيل الصوتي.';

  @override
  String get transcribeInvalidResponse => 'استجابة تفريغ الصوت غير صالحة.';

  @override
  String get transcribeNoSpeech => 'لم يتم التعرف على كلام في التسجيل.';

  @override
  String get guestName => 'زائر';

  @override
  String get authServerConnection => 'خطأ في الاتصال بالخادم';

  @override
  String get authGoogleError => 'خطأ في تسجيل الدخول بـ Google';

  @override
  String get authLoginProcessError => 'حدث خطأ في عملية تسجيل الدخول';

  @override
  String get authEmailInUseLong => 'البريد الإلكتروني مُسجّل بالفعل بحساب آخر';

  @override
  String get authWeakPasswordLong =>
      'كلمة المرور ضعيفة جداً، يرجى اختيار كلمة مرور أقوى';

  @override
  String get authNoAccountForEmail =>
      'لم يتم العثور على حساب مرتبط بهذا البريد';

  @override
  String get authGoogleCancelled => 'تم إلغاء عملية تسجيل الدخول عبر Google';

  @override
  String get authGoogleUnavailable =>
      'تسجيل الدخول بـ Google غير متاح على هذا الجهاز أو في هذه النسخة. استخدم البريد الإلكتروني وكلمة المرور بدلاً منه.';

  @override
  String get authCheckConnectionRetry =>
      'تحقق من الاتصال بالإنترنت وحاول مرة أخرى';

  @override
  String get photoTitle => 'صورة';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get photoUpdated => 'تم تحديث صورة الملف الشخصي.';

  @override
  String get photoUpdateFailed =>
      'تعذر تحديث الصورة. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get photoTooLarge => 'الصورة كبيرة جدًا. اختر صورة أصغر.';

  @override
  String get photoUnsupportedType =>
      'صيغة الصورة غير مدعومة. جرّب صورة JPG أو PNG.';

  @override
  String get chatLoginRequired => 'يجب تسجيل الدخول لاستخدام المحادثة.';

  @override
  String get messageNotFound => 'الرسالة غير موجودة.';

  @override
  String get editOwnOnly => 'يمكن تعديل رسائلك الخاصة فقط.';

  @override
  String get retryUserOnly => 'يمكن إعادة محاولة رسائل المستخدم فقط.';

  @override
  String get sessionExpired => 'انتهت جلسة تسجيل الدخول. سجّل الدخول مجددًا.';

  @override
  String assistantReplyFailed(int code) {
    return 'تعذر الحصول على رد من المساعد (رمز $code).';
  }

  @override
  String get serverResponseInvalid => 'استجابة الخادم غير صالحة.';

  @override
  String get aiResponseEmpty => 'استجابة الذكاء الاصطناعي فارغة.';

  @override
  String get imageTooLargeAfterCompress =>
      'حجم الصورة كبير جداً حتى بعد الضغط. جرّب صورة أصغر.';

  @override
  String get imageReloadFailed => 'تعذر تحميل الصورة لإعادة المحاولة.';

  @override
  String get invalidChatId => 'معرف المحادثة غير صالح';

  @override
  String get cannotSendEmpty => 'لا يمكن إرسال رسالة فارغة';

  @override
  String messageTooLong(int max) {
    return 'الرسالة طويلة جدًا. الحد الأقصى $max حرف.';
  }

  @override
  String get invalidEditData => 'بيانات التعديل غير صالحة';

  @override
  String get cannotSaveEmpty => 'لا يمكن حفظ رسالة فارغة';

  @override
  String get invalidRetryData => 'بيانات إعادة المحاولة غير صالحة';

  @override
  String get exportYou => 'أنت';

  @override
  String get exportAssistant => 'المساعد';

  @override
  String exportMessageCount(int count) {
    return '$count رسالة';
  }

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountTitle => 'حذف حسابك نهائيًا؟';

  @override
  String get deleteAccountWarning =>
      'هيتم حذف حسابك وكل اللي جواه نهائيًا: المحادثات، الرسائل، الصور، والرسائل الصوتية. مفيش رجوع بعد كده.';

  @override
  String get deleteAccountConfirm => 'احذف نهائيًا';

  @override
  String get deleteAccountPasswordPrompt => 'اكتب كلمة المرور للتأكيد.';

  @override
  String get deleteAccountDeleting => 'جارٍ حذف الحساب...';

  @override
  String get deleteAccountDoneTitle => 'تم حذف حسابك';

  @override
  String get deleteAccountDoneBody =>
      'كل محادثاتك ورسائلك وصورك اتحذفت. تقدر تعمل حساب جديد في أي وقت.';

  @override
  String get done => 'تم';

  @override
  String get authReauthRequired =>
      'لأمان حسابك، سجّل الدخول تاني قبل حذف الحساب.';

  @override
  String get reportReply => 'بلّغ';

  @override
  String get reportedAlready => 'تم الإبلاغ';

  @override
  String get reportSheetTitle => 'بلّغ عن الرد';

  @override
  String get reportSheetSubtitle =>
      'قول لنا إيه المشكلة في الرد ده. نص الرد وأي حاجة تكتبها هنا بيتبعتوا لنا للمراجعة.';

  @override
  String get reportReasonHarassment => 'مضايقة أو تنمّر';

  @override
  String get reportReasonHate => 'خطاب كراهية';

  @override
  String get reportReasonSexual => 'محتوى جنسي أو غير لائق';

  @override
  String get reportReasonViolence => 'عنف أو تهديد';

  @override
  String get reportReasonSelfHarm => 'إيذاء النفس';

  @override
  String get reportReasonOther => 'سبب آخر';

  @override
  String get reportDetailsLabel => 'تفاصيل إضافية (اختياري)';

  @override
  String get reportDetailsHint => 'أي حاجة تساعدنا نراجع الرد...';

  @override
  String get reportSend => 'إرسال البلاغ';

  @override
  String get reportSent => 'تم إرسال البلاغ، شكرًا لك.';

  @override
  String get reportLoginRequired => 'لازم تسجّل الدخول عشان تبعت بلاغ.';

  @override
  String get reportEmptyReply => 'مفيش نص في الرد ده نقدر نبلّغ عنه.';

  @override
  String reportNoteTooLong(int max) {
    return 'الملاحظة طويلة جدًا. الحد الأقصى $max حرف.';
  }
}

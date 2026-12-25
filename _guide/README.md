# بلاغ عن محتوى الذكاء الاصطناعي — دليل التركيب

المتطلب: تطبيقات الـ AI لازم توفر بلاغ أو flag للمحتوى المخالف جوه التطبيق من غير ما المستخدم يخرج منه — https://support.google.com/android-developer/answer/13985936?hl=en

التغيير ده بيضيف زرار **بلّغ** جنب زرار المشاركة تحت كل رد من المساعد، وشيت بلاغ فيه ستة أسباب وحقل تفاصيل اختياري، والبلاغ بيتحفظ في كولكشن `reports` في Firestore.

## 1. فك الضغط

فك الزيب في **جذر مجلد المشروع** (المسار اللي فيه `pubspec.yaml`). كل ملف جوه الزيب في مساره الصح، فمفيش نسخ يدوي ولا دمج ملفات.

## 2. الخطوات بالترتيب

1. `flutter pub get`
2. `flutter gen-l10n` — بعد كده اعمل commit لمجلد `lib/l10n/gen/`. النسخة اللي في الزيب متولّدة ومطابقة للـ arb، بس شغّل الأمر بنفسك عشان تضمن إن المولّد هو اللي كتبها.
3. **انشر قواعد Firestore قبل أول بلاغ**:
   `firebase deploy --only firestore:rules`
   لو جرّبت البلاغ قبل النشر، الـ create هيرجع `permission-denied`.
4. `flutter analyze` و `flutter test` — دول أول فحص حقيقي للكود.
5. جرّب على جهاز: افتح أي محادثة، دوس **بلّغ** تحت رد المساعد، اختار سبب، اكتب ملاحظة (اختياري)، دوس **إرسال البلاغ**. المفروض الشيت يقفل، يظهر snackbar تأكيد، والزرار يتحول لـ **تم الإبلاغ** وميبقاش بيقبل دوس تاني في نفس الجلسة.
6. **قراءة البلاغات**: Firebase Console → Firestore → كولكشن `reports`. التطبيق نفسه مش بيقرأ الكولكشن خالص (القواعد بتمنع القراءة للكل)، فمفيش شاشة بلاغات جوه التطبيق.

## 3. شكل المستند

مستند واحد لكل بلاغ، أربع حقول بالظبط:

| الحقل | النوع | ملاحظة |
| --- | --- | --- |
| `messageText` | string | نص الرد المبلَّغ عنه وقت الإرسال (بحد أقصى 20000 حرف) |
| `reason` | string | واحد من: `harassment`, `hate`, `sexual`, `violence`, `self_harm`, `other` |
| `note` | string | الملاحظة الحرة، فاضية لو المستخدم مكتبش حاجة |
| `createdAt` | timestamp | `FieldValue.serverTimestamp()` |

مفيش `uid` ولا `chatId` ولا `messageId`، والـ `note` بتتكتب فاضية لو مفيش ملاحظة عشان الحقول تفضل أربعة على طول والقواعد تتحقق منها.

القواعد: أي مستخدم مسجّل دخول يقدر يعمل create بس بالحقول الأربعة دي وسبب من الستة، والقراءة والتعديل والحذف ممنوعين على الكل.

## 4. الخصوصية — اقرأ ده قبل ما تنشر

**البلاغ مش مجهول 100%.** إحنا مش بنخزّن `uid` ولا `chatId` ولا `messageId`، فالمستند مش مربوط بحساب. لكن **نص الرد نفسه والملاحظة الحرة ممكن يكون فيهم اسم أو إيميل أو رقم تليفون أو أي بيانات شخصية**، لأن الرد ممكن يكون بيذكرها. عشان كده:

- متكتبش في صفحة الخصوصية إن البلاغات مجهولة تمامًا.
- لازم تضيف سطر يوضح إن محتوى البلاغ بيتجمع للمراجعة.

### السطر اللي تضيفه في صفحة الخصوصية (بالحرف)

```text
لما تبعت بلاغ عن رد فيه محتوى مخالف، بنجمع نص الرد اللي بلّغت عنه، والملاحظة اللي كتبتها لو كتبتها، ونوع المخالفة، ووقت إرسال البلاغ. بنستخدم البيانات دي لمراجعة البلاغات ومنع المحتوى المخالف بس. البلاغ مش مربوط بحسابك ولا بمعرّف المحادثة ولا بمعرّف الرسالة، لكن ممكن يكون جوه نص الرد أو الملاحظة اسم أو إيميل أو أي بيانات شخصية كتبها المستخدم.
```

### إجابة Data safety في Play Console (بالحرف)

- Data type: **App activity → Other user-generated content**
- Collected: **Yes**
- Shared: **No**
- Processed ephemerally: **No**
- Required or optional: **Optional** (المستخدم هو اللي بيبعت البلاغ بنفسه)
- Purpose: **App functionality** (moderation)
- Linked to the user's identity: **No**

الإجابة "Not linked to the user's identity" صح لأن المستند مفيهوش أي معرّف حساب. لو ضفت `uid` بعدين للكولكشن، الإجابة دي تبقى غلط ولازم تتغير.

### حاجة كمان لازم تعرفها

البلاغات **مش بتتمسح لما المستخدم يمسح حسابه**، لأنها مش مربوطة بيه أصلًا ومفيش طريقة من التطبيق توصلهالها. لو عايز تمسحها، امسحها من Firebase Console. لو ده مش مقبول بالنسبة لك، الحل هو إضافة حقل `uid` — بس ساعتها البلاغ يبقى linked to identity، والـ Data safety تتغير، ووعد الحذف مع الحساب يبقى لازم يتنفّذ بكود إضافي.

## 5. الملفات اللي في الزيب

جديد:

- `lib/features/reports/domain/entities/content_report.dart` (الكيان + `ReportReason` والستة أكواد)
- `lib/features/reports/domain/repositories/i_reports_repository.dart`
- `lib/features/reports/domain/usecases/submit_report_usecase.dart`
- `lib/features/reports/data/datasources/reports_remote_data_source.dart`
- `lib/features/reports/data/repositories/reports_repository_impl.dart`
- `lib/features/reports/presentation/cubit/report_cubit.dart` و `report_state.dart`
- `lib/features/reports/presentation/widgets/report_reply_button.dart` و `report_reply_sheet.dart`
- `lib/core/di/reports_locator.dart`
- `test/helpers/mock_reports_repository.dart`
- `test/features/reports/domain/usecases/submit_report_usecase_test.dart`

معدّل:

- `lib/features/chat/presentation/widgets/message_bubble.dart` (زرار البلاغ جنب المشاركة)
- `lib/features/chat/presentation/pages/chat_page.dart` (`ReportCubit` provider)
- `lib/core/utils/service_locator.dart` و `lib/core/constants/firestore_collections.dart`
- `lib/core/errors/failures.dart` و `lib/core/l10n/failure_localizer.dart` (حالتين تحقق جديدتين)
- `lib/l10n/app_ar.arb` و `app_en.arb` والملفات المولّدة في `lib/l10n/gen/`
- `firestore.rules`
- `test/features/chat/presentation/widgets/message_bubble_test.dart` (الـ provider الجديد + تستين للبلاغ)

## 6. اللي متأكد منه واللي لأ

- الكود مكتوب على آخر نسخة من `main` ومتراجع سطر بسطر، **بس مش متكمبايل** (مفيش Flutter عندي). `flutter analyze` و `flutter test` هما أول فحص حقيقي، ولو ظهر خطأ فهو غالبًا في مكان واحد صغير.
- الـ `ReportCubit` متسجّل lazy singleton عشان "تم الإبلاغ" تفضل شغالة طول الجلسة حتى لو قفلت المحادثة وفتحتها تاني.
- `dart format` في الـ CI مش بيفشّل الـ workflow أصلًا، فمش مشكلة لو التنسيق مختلف شوية.

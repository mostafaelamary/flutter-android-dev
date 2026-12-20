# Flutter + Android SDK على GitHub Codespaces

بيئة جاهزة لبناء تطبيقات Flutter وإنتاج ملف APK من داخل المتصفح، بدون تثبيت Flutter أو Android Studio على جهازك.

## ما الذي تجهّزه لك الحاوية

- **Flutter SDK 3.50.3** (قناة stable)
- **Java 17** (OpenJDK)
- **Android SDK**: command-line tools، وplatform-tools، و`platforms;android-35` و`android-36`، و`build-tools;35.0.0` و`36.0.0`، مع **قبول تراخيص أندرويد مسبقًا**
- إضافتا VS Code: Flutter و Dart
- تطبيق Flutter جاهز في `lib/main.dart` (أُنشئ بالأمر `flutter create`) بحيث يعمل البناء من أول مرة

## كيف تفتح Codespace

1. سجّل الدخول إلى GitHub بحسابك.
2. افتح صفحة المستودع: <https://github.com/mostafaelamary/flutter-android-dev>
3. اضغط الزر الأخضر **Code** ثم تبويب **Codespaces** ثم **Create codespace on main**.
   أو استخدم الرابط المباشر: <https://codespaces.new/mostafaelamary/flutter-android-dev>
4. أول مرة فقط: بناء الحاوية يستغرق عدة دقائق لأنه يثبّت Flutter و Android SDK. تابع التقدم في صفحة "Setting up your codespace".
5. بعد أن تصبح جاهزة تُفتح لك نافذة VS Code داخل المتصفح.
6. لفتحه في أي وقت لاحق: <https://github.com/codespaces>

## بناء ملف APK

من الطرفية (Terminal) داخل VS Code، في مجلد المشروع:

```bash
flutter build apk --debug
```

- أول بناء يأخذ وقتًا أطول لأن Gradle ينزّل اعتمادياته (في الاختبار استغرق حوالي 5 دقائق، والبناءات التالية أسرع بكثير).
- عند النجاح تظهر لك الرسالة:

```
✓ Built build/app/outputs/flutter-apk/app-debug.apk
```

## أين يوجد ملف APK

```
build/app/outputs/flutter-apk/app-debug.apk
```

للتحقق من وجوده وحجمه:

```bash
ls -lh build/app/outputs/flutter-apk/
```

حجم نسخة debug في الاختبار كان حوالي 151 ميجابايت. مجلد `build/` لا يُرفع إلى Git، لكنه موجود داخل الحاوية بعد البناء.

## كيف تنزّل الـ APK إلى جهازك

من داخل VS Code في المتصفح:

1. افتح لوحة المستكشف (Explorer) على اليسار.
2. اذهب إلى `build` ثم `app` ثم `outputs` ثم `flutter-apk`.
3. اضغط بزر الفأرة الأيمن على `app-debug.apk` واختر **Download**.

## تثبيت الـ APK على هاتف أندرويد

1. انقل الملف إلى الهاتف: كابل USB، أو Google Drive، أو أرسله لنفسك على واتساب أو تيليجرام.
2. افتح تطبيق **الملفات (Files)** في الهاتف واذهب إلى مجلد التنزيلات، ثم اضغط على `app-debug.apk`.
3. أول مرة سيطلب منك السماح بالتثبيت من مصدر غير معروف: اضغط **الإعدادات** ثم فعّل **السماح من هذا المصدر**، وارجع واضغط **تثبيت**.
4. بعد التثبيت افتح التطبيق من قائمة التطبيقات.

هذا الملف موقّع بمفتاح debug، وهو مناسب للتجربة على هاتفك فقط، وليس للنشر على Google Play.

## المحاكي لا يعمل داخل Codespaces

GitHub Codespaces يعمل على خوادم افتراضية لا توفّر **الافتراضية المتداخلة (nested virtualization)**، لذلك محاكي أندرويد (AVD) لن يقلع داخله ولن يعمل، وكذلك `flutter run` على محاكي.

الطريقة الصحيحة: تبني ملف APK على Codespaces، وتنزّله، وتثبّته على هاتفك الحقيقي وتجرّب عليه.

## أوامر مفيدة

```bash
flutter --version          # إصدار Flutter و Dart
flutter doctor -v          # حالة البيئة و Android SDK
flutter devices            # الأجهزة المتاحة
flutter build apk --debug  # بناء نسخة تجريبية
flutter build apk --release # نسخة الإصدار (تحتاج إعداد مفتاح توقيع خاص بك)
```

## الحصة المجانية

حساب GitHub المجاني يمنح حصة شهرية من Codespaces (ساعات-نواة وتخزين). الجهاز الافتراضي 4 أنوية يستهلك 4 ساعات-نواة عن كل ساعة عمل، لذلك:

- أوقف الـ Codespace عند الانتهاء من <https://github.com/codespaces> بدل تركه مفتوحًا.
- يمكنك ضبط مدة التوقف التلقائي من إعدادات Codespaces في حسابك.

## كيف تم التحقق من هذه البيئة

تم فتح Codespace فعليًا على هذا المستودع، وانتظر حتى اكتمل بناء الحاوية، ثم نُفِّذ داخل الطرفية:

```bash
flutter --version
flutter build apk --debug
```

والنتيجة: `Flutter 3.50.3 • channel stable • Dart 3.14.3`، وبناء ناجح أنتج الملف `build/app/outputs/flutter-apk/app-debug.apk`.

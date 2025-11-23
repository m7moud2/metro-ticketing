# ⚠️ مشكلة في تشغيل التطبيق على Android

## المشكلة
يوجد تعارض بين إصدار **Java 24** المثبت على جهازك وأدوات بناء **Android (Gradle)**.
- إصدار Java الحالي: **24 (Class Version 68)**
- هذا الإصدار حديث جداً ولم يتم دعمه بالكامل بعد من قبل أدوات Gradle المستقرة.

## الحل المقترح
يجب تثبيت إصدار Java أقدم وأكثر استقراراً (مثل Java 17 أو 21).

### الخطوات:

1. **تثبيت Java 17** (باستخدام Homebrew):
   ```bash
   brew install openjdk@17
   ```

2. **ربط النظام بـ Java 17**:
   ```bash
   sudo ln -sfn /opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-17.jdk
   ```

3. **تحديث ملف `android/gradle.properties`**:
   أضف السطر التالي (بعد التثبيت):
   ```properties
   org.gradle.java.home=/Library/Java/JavaVirtualMachines/openjdk-17.jdk/Contents/Home
   ```

## بديل مؤقت
يمكنك تشغيل التطبيق على **Chrome** أو **macOS** لتجربة الميزات الجديدة (نظام الأدمن) ريثما يتم حل مشكلة Android.

```bash
flutter run -d chrome
```
أو
```bash
flutter run -d macos
```

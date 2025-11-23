# إضافة أيقونة احترافية للتطبيق

## الطريقة 1: استخدام flutter_launcher_icons (موصى بها)

### 1. إضافة الحزمة إلى pubspec.yaml:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1
```

### 2. إضافة تكوين الأيقونة في pubspec.yaml:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"
  adaptive_icon_background: "#1565C0"
  adaptive_icon_foreground: "assets/icon/app_icon_foreground.png"
```

### 3. تشغيل الأمر:

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

---

## الطريقة 2: يدوياً

### للأندرويد:
1. ضع الأيقونات في:
   - `android/app/src/main/res/mipmap-hdpi/ic_launcher.png` (72x72)
   - `android/app/src/main/res/mipmap-mdpi/ic_launcher.png` (48x48)
   - `android/app/src/main/res/mipmap-xhdpi/ic_launcher.png` (96x96)
   - `android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png` (144x144)
   - `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png` (192x192)

### لـ iOS:
1. افتح `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
2. ضع الأيقونات بالأحجام المطلوبة

---

## تصميم الأيقونة المقترح:

### المواصفات:
- **الخلفية**: Gradient من `#1565C0` إلى `#42A5F5`
- **الأيقونة**: قطار مترو أبيض بسيط
- **الشكل**: مربع بزوايا دائرية
- **الحجم الأساسي**: 1024x1024 px

### العناصر:
1. خلفية زرقاء متدرجة
2. رمز قطار مترو أبيض في المنتصل
3. ظل خفيف للعمق
4. تصميم مسطح وعصري

---

## أدوات مفيدة لإنشاء الأيقونة:

1. **Canva**: https://www.canva.com/
2. **Figma**: https://www.figma.com/
3. **Adobe Express**: https://www.adobe.com/express/
4. **Icon Kitchen**: https://icon.kitchen/

---

## ملاحظات مهمة:

- استخدم صورة PNG بخلفية شفافة
- الحجم الموصى به: 1024x1024 بكسل
- تأكد من وضوح الأيقونة في الأحجام الصغيرة
- اختبر الأيقونة على خلفيات مختلفة (فاتحة وداكنة)

---

## الأيقونة المقترحة:

```
┌─────────────────────┐
│                     │
│   ╔═══════════╗    │
│   ║  ▬▬▬▬▬▬▬  ║    │  ← قطار مترو أبيض
│   ║  ▬▬▬▬▬▬▬  ║    │
│   ╚═══════════╝    │
│                     │
│   Metro Ticket     │  ← (اختياري)
└─────────────────────┘
    Gradient Blue
```

---

## بعد إضافة الأيقونة:

1. قم بإعادة بناء التطبيق:
   ```bash
   flutter clean
   flutter build apk  # للأندرويد
   flutter build ios  # لـ iOS
   ```

2. قم بتثبيت التطبيق على الجهاز
3. تحقق من ظهور الأيقونة على الشاشة الرئيسية

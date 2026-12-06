# سخن‌نگار (SokhanNegar)

اپ اندروید برای ساخت زیرنویس فارسی و انگلیسی ویدیو (بدون اینترنت، با Whisper.cpp).

## وضعیت فعلی: فاز ۱
انجام‌شده:
- تم تیره‌ی بنفش، فونت Vazirmatn (مجوز OFL)، رابط فارسی و راست‌به‌چپ
- ناوبری پایین با پنج بخش (خانه، پروژه‌ها، قالب‌ها، فونت، تنظیمات) و حفظ وضعیت هر بخش
- صفحه‌ی خانه با حالت خالی برای پروژه‌های اخیر
- آیکون برنامه

هنوز انجام نشده (فازهای بعدی): انتخاب ویدیو، Whisper، ویرایشگر، افکت‌ها، خروجی MP4.
دکمه‌های «پروژه‌ی جدید» و «زیرنویس خودکار» فعلاً فقط پیام «فاز بعدی» نشان می‌دهند.

## ساخت APK

### روش ۱: GitHub Actions (بدون نصب چیزی)
1. این پوشه را در یک مخزن GitHub آپلود کن.
2. به تب Actions برو و workflow با نام «Build APK» را اجرا کن.
3. در پایان، فایل `sokhannegar-debug-apk` را از بخش Artifacts دانلود کن (داخلش `app-debug.apk` است).

### روش ۲: روی کامپیوتر خودت
نیازمند Flutter (نسخه‌ی stable) و Android SDK:
```
flutter create --platforms=android --project-name sokhannegar --org com.sokhannegar .
flutter pub get
dart run flutter_launcher_icons
flutter build apk --debug
```
فایل خروجی: `build/app/outputs/flutter-apk/app-debug.apk`

## مجوزها
فونت Vazirmatn تحت SIL OFL 1.1 است (`assets/fonts/OFL.txt`).

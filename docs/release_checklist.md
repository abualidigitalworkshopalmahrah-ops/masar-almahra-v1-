# قائمة التحقق قبل الإصدار — مسار المهرة

## 1. إعدادات Supabase
- [ ] التحقق من وجود مشروع `masar-al-mahra-v1` وأنه في حالة Active.
- [ ] التأكد من إنشاء حاوية التخزين `driver-documents` مع سياسات الصلاحيات (RLS).
- [ ] التحقق من عمل دالة RPC `redeem_activation_code`.
- [ ] التحقق من جدول `profiles` وعمود `role` (`admin` / `driver`).

## 2. أسرار GitHub Actions
- [ ] التأكد من وجود `SUPABASE_URL` في Repository Secrets.
- [ ] التأكد من وجود `SUPABASE_ANON_KEY` في Repository Secrets.

## 3. سلامة الكود والبناء
- [ ] وجود `environment: sdk` في ملف `pubspec.yaml`.
- [ ] اجتياز `flutter pub get` بدون أخطاء.
- [ ] اجتياز `flutter analyze --no-fatal-infos` بدون أخطاء (Errors).
- [ ] بناء نسخة `app-debug.apk` وتحميلها من Artifacts.

## 4. الاختبار الميداني على الأندرويد
- [ ] تسجيل الدخول بحساب سائق والتأكد من التوجيه إلى `DriverHomeScreen`.
- [ ] تسجيل الدخول بحساب مدير والتأكد من التوجيه إلى `AdminDashboardScreen`.
- [ ] اختبار رفع وثيقة إلى `driver-documents`.
- [ ] اختبار تفعيل كود اشتراك عبر `RedeemCodeScreen`.
- [ ] اختبار أزرار الاتصال وواتساب (`SupportActions`).

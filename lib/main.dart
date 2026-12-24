class AppConfig {
  static const String appName = 'مسار المهرة';
  static const String appTagline = 'طريقك آمن وسومك أوضح';
  static const String orgName = 'ورشة أبوعلي الرقمية-المهرة';

  // ضع قيم مشروع masar-al-mahra-v1 عبر --dart-define عند التشغيل والبناء
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  // أرقام الإدارة والدعم
  static const String supportPhone = '+967771266717';
  static const String supportWhatsApp = '+967718178440';

  // أسماء الموارد المؤكدة في Supabase
  static const String driverDocumentsBucket = 'driver-documents';
  static const String redeemRpcName = 'redeem_activation_code';
}

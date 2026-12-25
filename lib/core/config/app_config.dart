class AppConfig {
  static const String appName = 'مسار المهرة';
  static const String appTagline = 'منظومة النقل والوثائق';
  static const String orgName = 'ورشة أبوعلي الرقمية-المهرة';
  static const String driverDocumentsBucket = 'driver-documents';
  static const String supportPhone = '+967771266717';
  static const String whatsappPhone = '+967718178440';

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://glfwfohpuylpihycliwt.supabase.co',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );
}

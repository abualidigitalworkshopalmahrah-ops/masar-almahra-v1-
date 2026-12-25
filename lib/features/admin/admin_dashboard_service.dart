import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/app_config.dart';

class AdminDashboardService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<String> getSignedDocumentUrl(String path) {
    return _client.storage
        .from(AppConfig.driverDocumentsBucket)
        .createSignedUrl(path, 300);
  }

  Future<List>> fetchRecentOrders() async {
    final rows = await _client
        .from('orders')
        .select('id, pickup_lat, pickup_lng, dropoff_lat, dropoff_lng')
        .limit(20);
    return List>.from(rows);
  }
}

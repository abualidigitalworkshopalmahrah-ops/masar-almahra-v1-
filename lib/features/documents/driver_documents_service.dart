import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/app_config.dart';

class DriverDocumentsService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<String> uploadDocument({
    required Uint8List bytes,
    required String fileName,
    String contentType = 'image/jpeg',
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw const AuthException('يجب تسجيل الدخول أولاً.');
    }

    final path = '${user.id}/$fileName';
    await _client.storage
        .from(AppConfig.driverDocumentsBucket)
        .uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(contentType: contentType, upsert: true),
        );

    return path;
  }

  Future<List<FileObject>> listMyDocuments() async {
    final user = _client.auth.currentUser;
    if (user == null) return [];

    return _client.storage
        .from(AppConfig.driverDocumentsBucket)
        .list(path: user.id);
  }
}

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/app_config.dart';
import '../../core/widgets/support_actions.dart';
import '../activation/redeem_code_screen.dart';
import '../documents/driver_documents_screen.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            onPressed: () => Supabase.instance.client.auth.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            AppConfig.appTagline,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RedeemCodeScreen()),
            ),
            icon: const Icon(Icons.qr_code),
            label: const Text('تفعيل كود الاشتراك'),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DriverDocumentsScreen()),
            ),
            icon: const Icon(Icons.upload_file),
            label: const Text('رفع الوثائق'),
          ),
          const SizedBox(height: 24),
          const SupportActions(),
        ],
      ),
    );
  }
}

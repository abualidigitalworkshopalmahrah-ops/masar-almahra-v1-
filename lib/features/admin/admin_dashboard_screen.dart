import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/app_config.dart';
import '../../core/widgets/support_actions.dart';
import '../tracking/trip_map_screen.dart';
import 'admin_dashboard_service.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = AdminDashboardService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الإدارة - ${AppConfig.orgName}'),
        actions: [
          IconButton(
            onPressed: () => Supabase.instance.client.auth.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FutureBuilder<List>>(
            future: service.fetchRecentOrders(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final orders = snapshot.data ?? [];
              if (orders.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('لا توجد طلبات مسجلة حالياً.'),
                  ),
                );
              }
              return Column(
                children: orders.map((order) {
                  final id = order['id'].toString();
                  return Card(
                    child: ListTile(
                      title: Text('طلب رقم: $id'),
                      trailing: const Icon(Icons.map),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => TripMapScreen(
                              orderId: id,
                              tripId: id,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 24),
          const SupportActions(),
        ],
      ),
    );
  }
}

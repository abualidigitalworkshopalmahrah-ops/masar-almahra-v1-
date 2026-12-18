import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

const String kSupabaseUrl = 'https://glfwfohpuylpihycliwt.supabase.co';
const String kSupabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

const Color kBgDark = Color(0xFF0A1218);
const Color kSurfaceDark = Color(0xFF12202A);
const Color kPrimary = Color(0xFF0F766E); // أخضر زمردي داكن
const Color kAccent = Color(0xFFD4A359);  // ذهبي رملي

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: kSupabaseUrl,
    anonKey: kSupabaseAnonKey,
  );
  runApp(const MasarAlMahraApp());
}

class MasarAlMahraApp extends StatelessWidget {
  const MasarAlMahraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسار المهرة',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBgDark,
        colorScheme: const ColorScheme.dark(
          primary: kPrimary,
          secondary: kAccent,
          surface: kSurfaceDark,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// 1. شاشة الفتح الفخمة (بدون عبارات لفظية، انتقال سلس)
// ==========================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showText = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 550), () {
      if (mounted) setState(() => _showText = true);
    });
    Timer(const Duration(milliseconds: 1900), _goNext);
  }

  Future<void> _goNext() async {
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString('profile_id');
    final savedRole = prefs.getString('profile_role');
    final savedName = prefs.getString('profile_name') ?? '';
    final savedPhone = prefs.getString('profile_phone') ?? '';

    Widget target = const RoleSelectScreen();
    if (savedId != null && savedRole != null) {
      final session = UserSession(
        id: savedId,
        name: savedName,
        phone: savedPhone,
        role: savedRole,
      );
      target = savedRole == 'admin'
          ? AdminDashboardScreen(session: session)
          : HomeShellScreen(session: session);
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => target,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kBgDark,
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: _showText ? 1.0 : 0.88,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutCubic,
                      child: AnimatedOpacity(
                        opacity: 1,
                        duration: const Duration(milliseconds: 450),
                        child: Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            color: kSurfaceDark,
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: kAccent.withOpacity(0.55), width: 1.5),
                          ),
                          child: const Icon(Icons.route_rounded, size: 46, color: kAccent),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AnimatedSlide(
                      offset: _showText ? Offset.zero : const Offset(0, 0.25),
                      duration: const Duration(milliseconds: 450),
                      curve: Curves.easeOutCubic,
                      child: AnimatedOpacity(
                        opacity: _showText ? 1 : 0,
                        duration: const Duration(milliseconds: 450),
                        child: const Column(
                          children: [
                            Text(
                              'مَسار المَهرة',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.4,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'طريقك آمن • سومك أوضح',
                              style: TextStyle(fontSize: 13, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Text(
                  'ورشة أبوعلي الرقمية',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: Colors.white38),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserSession {
  final String id;
  final String name;
  final String phone;
  final String role;
  UserSession({required this.id, required this.name, required this.phone, required this.role});
}

// ==========================================
// 2. شاشة اختيار الصفة (بدون إيميل)
// ==========================================
class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});

  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  String _selectedRole = 'rider';
  bool _loading = false;

  Future<void> _continue() async {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    if (name.isEmpty || phone.isEmpty) {
      _toast('أدخل الاسم ورقم الجوال');
      return;
    }

    setState(() => _loading = true);
    try {
      final db = Supabase.instance.client;
      final existing = await db.from('profiles').select().eq('phone', phone).maybeSingle();

      String profileId;
      String role = _selectedRole;

      if (existing != null) {
        profileId = existing['id'] as String;
        role = (existing['role'] as String?) ?? _selectedRole;
      } else {
        if (_selectedRole == 'driver') {
          final code = _codeCtrl.text.trim();
          if (code.isEmpty) {
            _toast('أدخل كود التفعيل للسائق');
            setState(() => _loading = false);
            return;
          }
          final codeRow = await db
              .from('activation_codes')
              .select()
              .eq('code', code)
              .eq('is_used', false)
              .maybeSingle();
          if (codeRow == null) {
            _toast('كود التفعيل غير صالح أو مستخدم');
            setState(() => _loading = false);
            return;
          }
          final inserted = await db
              .from('profiles')
              .insert({
                'full_name': name,
                'phone': phone,
                'role': 'driver',
                'driver_status': 'pending',
              })
              .select()
              .single();
          profileId = inserted['id'] as String;
          await db.from('activation_codes').update({
            'is_used': true,
            'used_by': profileId,
            'used_at': DateTime.now().toIso8601String(),
          }).eq('id', codeRow['id']);
        } else {
          final inserted = await db
              .from('profiles')
              .insert({
                'full_name': name,
                'phone': phone,
                'role': 'rider',
                'driver_status': 'none',
              })
              .select()
              .single();
          profileId = inserted['id'] as String;
        }
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_id', profileId);
      await prefs.setString('profile_role', role);
      await prefs.setString('profile_name', name);
      await prefs.setString('profile_phone', phone);

      if (!mounted) return;
      final session = UserSession(id: profileId, name: name, phone: phone, role: role);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => role == 'admin'
              ? AdminDashboardScreen(session: session)
              : HomeShellScreen(session: session),
        ),
      );
    } catch (e) {
      _toast('تعذر الدخول: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مسار المهرة'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
              ),
              child: const Text('الإدارة', style: TextStyle(color: kAccent)),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Row(
              children: [
                Expanded(child: _roleCard('rider', 'راكب / زبون', Icons.person_rounded)),
                const SizedBox(width: 12),
                Expanded(child: _roleCard('driver', 'سائق / كابتن', Icons.local_taxi_rounded)),
              ],
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'الاسم الكامل', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'رقم الجوال', border: OutlineInputBorder()),
            ),
            if (_selectedRole == 'driver') ...[
              const SizedBox(height: 12),
              TextField(
                controller: _codeCtrl,
                decoration: const InputDecoration(labelText: 'كود التفعيل (30 يوم)', border: OutlineInputBorder()),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _loading ? null : _continue,
              style: FilledButton.styleFrom(
                backgroundColor: kAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(_loading ? 'جاري الدخول...' : 'دخول مباشر'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleCard(String role, String label, IconData icon) {
    final active = _selectedRole == role;
    return InkWell(
      onTap: () => setState(() => _selectedRole = role),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: active ? kPrimary.withOpacity(0.28) : kSurfaceDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: active ? kAccent : Colors.white12, width: 1.5),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: active ? kAccent : Colors.white70),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. الواجهة الرئيسية (السوم + الفرزات + المجتمع)
// ==========================================
class HomeShellScreen extends StatefulWidget {
  final UserSession session;
  const HomeShellScreen({super.key, required this.session});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      OrdersTab(session: widget.session),
      FarzatTab(session: widget.session),
      CommunityTab(session: widget.session),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('مسار المهرة • ${widget.session.name}'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout_rounded),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                if (!mounted) return;
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
                );
              },
            ),
          ],
        ),
        body: tabs[_tab],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.gavel_rounded), label: 'السوم'),
            NavigationDestination(icon: Icon(Icons.directions_bus_rounded), label: 'الفرزات'),
            NavigationDestination(icon: Icon(Icons.campaign_rounded), label: 'المجتمع'),
          ],
        ),
      ),
    );
  }
}

class OrdersTab extends StatefulWidget {
  final UserSession session;
  const OrdersTab({super.key, required this.session});

  @override
  State<OrdersTab> createState() => _OrdersTabState();
}

class _OrdersTabState extends State<OrdersTab> {
  final _pickup = TextEditingController();
  final _dropoff = TextEditingController();
  final _price = TextEditingController();
  String _type = 'ride';

  Future<void> _createOrder() async {
    if (_pickup.text.trim().isEmpty || _dropoff.text.trim().isEmpty) return;
    await Supabase.instance.client.from('orders').insert({
      'rider_id': widget.session.id,
      'order_type': _type,
      'pickup_label': _pickup.text.trim(),
      'dropoff_label': _dropoff.text.trim(),
      'suggested_price': double.tryParse(_price.text.trim()),
      'status': 'bidding',
    });
    _pickup.clear();
    _dropoff.clear();
    _price.clear();
  }

  @override
  Widget build(BuildContext context) {
    final stream = Supabase.instance.client
        .from('orders')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false);

    return Column(
      children: [
        if (widget.session.role == 'rider')
          Card(
            margin: const EdgeInsets.all(12),
            color: kSurfaceDark,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'ride', label: Text('مشوار')),
                      ButtonSegment(value: 'delivery', label: Text('توصيل')),
                    ],
                    selected: {_type},
                    onSelectionChanged: (v) => setState(() => _type = v.first),
                  ),
                  const SizedBox(height: 8),
                  TextField(controller: _pickup, decoration: const InputDecoration(labelText: 'نقطة الانطلاق')),
                  TextField(controller: _dropoff, decoration: const InputDecoration(labelText: 'الوجهة')),
                  TextField(
                    controller: _price,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'سومك المقترح'),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _createOrder,
                      style: FilledButton.styleFrom(backgroundColor: kAccent, foregroundColor: Colors.black),
                      child: const Text('إطلاق طلب السوم'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: StreamBuilder<List>>(
            stream: stream,
            builder: (context, snap) {
              final rows = snap.data ?? [];
              if (rows.isEmpty) return const Center(child: Text('لا توجد طلبات نشطة الآن'));
              return ListView.builder(
                itemCount: rows.length,
                itemBuilder: (_, i) {
                  final r = rows[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    color: kSurfaceDark,
                    child: ListTile(
                      title: Text('${r['pickup_label']} ← ${r['dropoff_label']}'),
                      subtitle: Text('الحالة: ${r['status']} • السوم: ${r['suggested_price'] ?? '-'}'),
                      trailing: Text('PIN ${r['pin_code']}', style: const TextStyle(color: kAccent, fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class FarzatTab extends StatefulWidget {
  final UserSession session;
  const FarzatTab({super.key, required this.session});

  @override
  State<FarzatTab> createState() => _FarzatTabState();
}

class _FarzatTabState extends State<FarzatTab> {
  String _route = 'oman';

  @override
  Widget build(BuildContext context) {
    final stream = Supabase.instance.client
        .from('farzat_queue')
        .stream(primaryKey: ['id'])
        .eq('route_key', _route)
        .order('queue_number');

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'oman', label: Text('عُمان')),
              ButtonSegment(value: 'coast_mukalla', label: Text('المكلا')),
              ButtonSegment(value: 'aden_provinces', label: Text('عدن/المحافظات')),
            ],
            selected: {_route},
            onSelectionChanged: (v) => setState(() => _route = v.first),
          ),
        ),
        Expanded(
          child: StreamBuilder<List>>(
            stream: stream,
            builder: (_, snap) {
              final rows = snap.data ?? [];
              if (rows.isEmpty) return const Center(child: Text('لا يوجد دور نشط في هذه الفرزة'));
              return ListView.builder(
                itemCount: rows.length,
                itemBuilder: (_, i) {
                  final r = rows[i];
                  return ListTile(
                    leading: CircleAvatar(backgroundColor: kAccent, child: Text('#${r['queue_number']}')),
                    title: Text('مقاعد متاحة: ${r['seats_available']}'),
                    subtitle: Text('الحالة: ${r['status']}'),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class CommunityTab extends StatelessWidget {
  final UserSession session;
  const CommunityTab({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final stream = Supabase.instance.client
        .from('community_posts')
        .stream(primaryKey: ['id'])
        .eq('is_active', true)
        .order('created_at', ascending: false);

    return StreamBuilder<List>>(
      stream: stream,
      builder: (_, snap) {
        final rows = snap.data ?? [];
        if (rows.isEmpty) return const Center(child: Text('لا توجد إعلانات أو بلاغات حاليًا'));
        return ListView.builder(
          itemCount: rows.length,
          itemBuilder: (_, i) {
            final r = rows[i];
            final phone = r['contact_phone'] as String?;
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              color: kSurfaceDark,
              child: ListTile(
                title: Text(r['title'] ?? ''),
                subtitle: Text(r['description'] ?? ''),
                trailing: phone == null
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.phone_rounded, color: kAccent),
                        onPressed: () => launchUrl(Uri.parse('tel:$phone')),
                      ),
              ),
            );
          },
        );
      },
    );
  }
}

// ==========================================
// 4. لوحة الإدارة السلسة (بدون تعقيد)
// ==========================================
class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('دخول الإدارة')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _pass,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'رمز الإدارة', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (_pass.text.trim() == 'MHR-ADMIN-2026') {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => AdminDashboardScreen(
                            session: UserSession(id: 'admin', name: 'الإدارة', phone: '', role: 'admin'),
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('رمز الإدارة غير صحيح')),
                      );
                    }
                  },
                  child: const Text('فتح اللوحة'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminDashboardScreen extends StatefulWidget {
  final UserSession session;
  const AdminDashboardScreen({super.key, required this.session});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _tab = 0;
  String? _lastCode;

  Future<void> _generateCode() async {
    final rnd = Random.secure();
    final code = 'MHR-${100000 + rnd.nextInt(899999)}';
    await Supabase.instance.client.from('activation_codes').insert({
      'code': code,
      'duration_days': 30,
      'customs_grace_days': 7,
    });
    setState(() => _lastCode = code);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إدارة مسار المهرة')),
        body: Column(
          children: [
            // شريط علوي من 3 أرقام سريعة
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(child: _kpi('الرحلات', 'orders')),
                  const SizedBox(width: 8),
                  Expanded(child: _kpi('السائقون', 'profiles')),
                  const SizedBox(width: 8),
                  Expanded(child: _kpi('المجتمع', 'community_posts')),
                ],
              ),
            ),
            Expanded(
              child: _tab == 0
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FilledButton.icon(
                            onPressed: _generateCode,
                            icon: const Icon(Icons.key_rounded),
                            label: const Text('+ توليد كود تفعيل 30 يوم'),
                            style: FilledButton.styleFrom(backgroundColor: kAccent, foregroundColor: Colors.black),
                          ),
                          if (_lastCode != null) ...[
                            const SizedBox(height: 16),
                            SelectableText(_lastCode!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          ],
                        ],
                      ),
                    )
                  : _tab == 1
                      ? _driversList()
                      : _adsCreator(),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.vpn_key_rounded), label: 'الأكواد'),
            NavigationDestination(icon: Icon(Icons.verified_user_rounded), label: 'السائقون'),
            NavigationDestination(icon: Icon(Icons.storefront_rounded), label: 'الإعلانات'),
          ],
        ),
      ),
    );
  }

  Widget _kpi(String label, String table) {
    return FutureBuilder<List<dynamic>>(
      future: Supabase.instance.client.from(table).select('id'),
      builder: (_, snap) {
        final count = snap.data?.length ?? 0;
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: kSurfaceDark, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              Text('$count', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kAccent)),
              Text(label, style: const TextStyle(fontSize: 12)),
            ],
          ),
        );
      },
    );
  }

  Widget _driversList() {
    return StreamBuilder<List>>(
      stream: Supabase.instance.client.from('profiles').stream(primaryKey: ['id']).eq('role', 'driver'),
      builder: (_, snap) {
        final rows = snap.data ?? [];
        return ListView.builder(
          itemCount: rows.length,
          itemBuilder: (_, i) {
            final d = rows[i];
            return ListTile(
              title: Text('${d['full_name']} (${d['phone']})'),
              subtitle: Text('الحالة: ${d['driver_status']}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle, color: Colors.greenAccent),
                    onPressed: () => Supabase.instance.client
                        .from('profiles')
                        .update({'driver_status': 'approved'})
                        .eq('id', d['id']),
                  ),
                  IconButton(
                    icon: const Icon(Icons.pause_circle, color: Colors.orangeAccent),
                    onPressed: () => Supabase.instance.client
                        .from('profiles')
                        .update({'driver_status': 'suspended'})
                        .eq('id', d['id']),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _adsCreator() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'عنوان العرض أو التنبيه')),
          TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'التفاصيل')),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () async {
              if (titleCtrl.text.trim().isEmpty) return;
              await Supabase.instance.client.from('community_posts').insert({
                'post_type': 'ad',
                'title': titleCtrl.text.trim(),
                'description': descCtrl.text.trim(),
                'is_active': true,
              });
              titleCtrl.clear();
              descCtrl.clear();
            },
            child: const Text('نشر في المجتمع'),
          ),
        ],
      ),
    );
  }
}

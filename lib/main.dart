import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MasarAlmahraApp());
}

class MasarAlmahraApp extends StatelessWidget {
  const MasarAlmahraApp({super.key});

  static const Color bgDark = Color(0xFF071512);
  static const Color cardDark = Color(0xFF0E231F);
  static const Color emerald = Color(0xFF0FA37F);
  static const Color gold = Color(0xFFE5C17A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسار المهرة',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        colorScheme: const ColorScheme.dark(
          primary: emerald,
          secondary: gold,
          surface: cardDark,
          error: Color(0xFFE53935),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bgDark,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: CardTheme(
          color: cardDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF1D423A)),
          ),
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeShell()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF061310),
                    Color(0xFF0C2620),
                    Color(0xFF071613),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 18),
                            Container(
                              width: 118,
                              height: 118,
                              decoration: BoxDecoration(
                                color: const Color(0xCC0D241F),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: MasarAlmahraApp.gold,
                                  width: 1.6,
                                ),
                              ),
                              child: const Icon(
                                Icons.alt_route,
                                size: 58,
                                color: MasarAlmahraApp.emerald,
                              ),
                            ),
                            const SizedBox(height: 28),
                            const Text(
                              'مسار المهرة',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Masar Al Mahra',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFFD5E5DF),
                              ),
                            ),
                            const SizedBox(height: 22),
                            const Text(
                              'طريقك آمن\nوسومك أوضح',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                height: 1.35,
                                fontWeight: FontWeight.bold,
                                color: MasarAlmahraApp.gold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const SizedBox(
                              width: 40,
                              height: 40,
                              child: CircularProgressIndicator(
                                strokeWidth: 3.5,
                                color: MasarAlmahraApp.emerald,
                              ),
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'جاري التحميل بأمان...',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const HomeShell(),
                                  ),
                                );
                              },
                              child: const Text('دخول مباشر'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RpcResult {
  RpcResult({
    required this.ok,
    required this.message,
    this.durationDays,
    this.expiresAt,
  });

  final bool ok;
  final String message;
  final int? durationDays;
  final String? expiresAt;
}

class SupabaseBridge {
  SupabaseBridge({required this.url, required this.anonKey});

  final String url;
  final String anonKey;

  bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;

  Map<String, String> get _headers => {
        'apikey': anonKey,
        'Authorization': 'Bearer $anonKey',
        'Content-Type': 'application/json',
      };

  Future<List>> fetchRows(
    String table, {
    String query = 'order=created_at.desc&limit=30',
  }) async {
    if (!isConfigured) return const [];
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/$table?$query');
      final req = await client.getUrl(uri);
      _headers.forEach(req.headers.set);
      final res = await req.close().timeout(const Duration(seconds: 8));
      final body = await res.transform(utf8.decoder).join();
      if (res.statusCode < 200 || res.statusCode >= 300) return const [];
      final decoded = jsonDecode(body);
      if (decoded is List) {
        return decoded
            .whereType()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
      return const [];
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }

  Future?> insertReturning(
    String table,
    Map<String, dynamic> body,
  ) async {
    if (!isConfigured) return null;
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/$table');
      final req = await client.postUrl(uri);
      _headers.forEach(req.headers.set);
      req.headers.set('Prefer', 'return=representation');
      req.add(utf8.encode(jsonEncode(body)));
      final res = await req.close().timeout(const Duration(seconds: 8));
      final text = await res.transform(utf8.decoder).join();
      if (res.statusCode < 200 || res.statusCode >= 300) return null;
      final decoded = jsonDecode(text);
      if (decoded is List && decoded.isNotEmpty) {
        final first = decoded.first;
        if (first is Map) {
          return Map<String, dynamic>.from(first);
        }
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  Future<bool> insertRow(String table, Map<String, dynamic> body) async {
    if (!isConfigured) return false;
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/$table');
      final req = await client.postUrl(uri);
      _headers.forEach(req.headers.set);
      req.headers.set('Prefer', 'return=minimal');
      req.add(utf8.encode(jsonEncode(body)));
      final res = await req.close().timeout(const Duration(seconds: 8));
      await res.drain<void>();
      return res.statusCode >= 200 && res.statusCode < 300;
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  Future<RpcResult> activateDriverWithCode({
    required String code,
    String? driverId,
  }) async {
    if (!isConfigured) {
      return RpcResult(
        ok: false,
        message: 'مفتاح SUPABASE_ANON_KEY غير ممرر في البناء.',
      );
    }
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/rpc/activate_driver_with_code');
      final req = await client.postUrl(uri);
      _headers.forEach(req.headers.set);
      final payload = <String, dynamic>{'p_code': code};
      if (driverId != null && driverId.isNotEmpty) {
        payload['p_driver_id'] = driverId;
      }
      req.add(utf8.encode(jsonEncode(payload)));
      final res = await req.close().timeout(const Duration(seconds: 8));
      final text = await res.transform(utf8.decoder).join();
      if (res.statusCode < 200 || res.statusCode >= 300) {
        return RpcResult(
          ok: false,
          message: 'فشل الاتصال بدالة التفعيل (${res.statusCode}).',
        );
      }
      final decoded = jsonDecode(text);
      if (decoded is Map) {
        final map = Map<String, dynamic>.from(decoded);
        return RpcResult(
          ok: map['ok'] == true,
          message: (map['message'] ?? 'تمت المعالجة').toString(),
          durationDays:
              map['duration_days'] is int ? map['duration_days'] as int : null,
          expiresAt: map['expires_at']?.toString(),
        );
      }
      return RpcResult(ok: false, message: 'رد غير متوقع من الخادم.');
    } catch (e) {
      return RpcResult(ok: false, message: 'تعذر إتمام التفعيل: $e');
    } finally {
      client.close(force: true);
    }
  }
}

class DriverRecord {
  DriverRecord({
    this.id,
    required this.ref,
    required this.driver,
    required this.code,
    required this.traffic,
    required this.state,
    required this.daysLeft,
    this.expiresAt,
  });

  final String? id;
  final String ref;
  final String driver;
  final String code;
  final String traffic;
  String state;
  int daysLeft;
  String? expiresAt;

  factory DriverRecord.fromJson(Map<String, dynamic> row) {
    final rawStatus = (row['status'] ?? 'pending_alt_review').toString();
    final mappedState = rawStatus == 'active' ? 'مفعل' : rawStatus;
    int days = 30;
    final exp = row['subscription_expires_at']?.toString();
    if (exp != null) {
      final parsed = DateTime.tryParse(exp);
      if (parsed != null) {
        days = parsed.difference(DateTime.now().toUtc()).inDays.clamp(0, 365);
      }
    }
    return DriverRecord(
      id: row['id']?.toString(),
      ref: (row['ref_code'] ?? 'DRV-LIVE').toString(),
      driver: (row['full_name'] ?? 'سائق').toString(),
      code: 'MHR-TEST-2026',
      traffic: row['alt_guarantee_approved'] == true
          ? 'ضمانة معتمدة / تحقق'
          : 'بانتظار المطابقة',
      state: mappedState,
      daysLeft: days,
      expiresAt: exp,
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const String _supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://glfwfohpuylpihycliwt.supabase.co',
  );
  static const String _supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  late final SupabaseBridge _bridge = SupabaseBridge(
    url: _supabaseUrl,
    anonKey: _supabaseAnonKey,
  );

  int _selectedTab = 0;
  bool _isDriverMode = true;
  bool _driverOnline = false;
  bool _isSyncingDrivers = false;
  bool _isActivating = false;
  String _lastSyncStatus = 'بانتظار المزامنة';
  String? _lastActivationMessage;
  String? _selectedDriverId;

  final TextEditingController _codeCtrl =
      TextEditingController(text: 'MHR-TEST-2026');

  final List<DriverRecord> _drivers = [
    DriverRecord(
      ref: 'DRV-1045',
      driver: 'صلاح رشاد السعدي',
      code: 'MHR-TEST-2026',
      traffic: 'معتمد مرورياً (رقم 4082)',
      state: 'pending_alt_review',
      daysLeft: 30,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedDriverId = _drivers.first.id;
    _refreshDriversFromSupabase();
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _refreshDriversFromSupabase() async {
    setState(() => _isSyncingDrivers = true);
    final rows = await _bridge.fetchRows('drivers');
    if (!mounted) return;
    if (rows.isNotEmpty) {
      final loaded = rows.map(DriverRecord.fromJson).toList();
      setState(() {
        _drivers
          ..clear()
          ..addAll(loaded);
        _selectedDriverId = loaded.first.id;
        _driverOnline = loaded.first.state == 'مفعل';
        _lastSyncStatus = 'تمت قراءة ${loaded.length} سائق من Supabase';
        _isSyncingDrivers = false;
      });
    } else {
      setState(() {
        _lastSyncStatus = _bridge.isConfigured
            ? 'لا توجد صفوف مقروءة في drivers (تحقق من RLS أو السجلات)'
            : 'وضع محلي (مفتاح anon غير مضبوط)';
        _isSyncingDrivers = false;
      });
    }
  }

  Future<void> _activateSelectedDriver() async {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      _showSnack('أدخل كود التفعيل أولًا', color: Colors.orangeAccent);
      return;
    }

    setState(() => _isActivating = true);
    final res = await _bridge.activateDriverWithCode(
      code: code,
      driverId: _selectedDriverId,
    );
    if (!mounted) return;

    setState(() {
      _isActivating = false;
      _lastActivationMessage = res.message;
      _lastSyncStatus = res.ok ? 'مفعل عبر RPC' : 'مرفوض: ${res.message}';
      if (res.ok) {
        _driverOnline = true;
        final idx = _drivers.indexWhere((d) => d.id == _selectedDriverId);
        if (idx != -1) {
          _drivers[idx].state = 'مفعل';
          _drivers[idx].daysLeft = res.durationDays ?? 30;
          _drivers[idx].expiresAt = res.expiresAt;
        }
      }
    });

    _showSnack(
      res.message,
      color: res.ok ? MasarAlmahraApp.emerald : Colors.redAccent,
    );
    if (res.ok) {
      await _refreshDriversFromSupabase();
    }
  }

  void _openRegisterDriverSheet() {
    final nameCtrl = TextEditingController(text: 'سالم بن حبتور');
    final plateCtrl = TextEditingController(text: '8502 / مؤقت المهرة');
    bool altApproved = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: MasarAlmahraApp.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModal) => Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 18,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'تسجيل سائق جديد في قاعدة البيانات',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: MasarAlmahraApp.gold,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: plateCtrl,
                decoration: const InputDecoration(
                  labelText: 'رقم اللوحة / الترخيص المؤقت',
                  border: OutlineInputBorder(),
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: altApproved,
                onChanged: (v) => setModal(() => altApproved = v ?? true),
                title: const Text('ضمانة بديلة / كفالة معتمدة'),
              ),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    final ref = 'DRV-${1050 + _drivers.length}';
                    final created = await _bridge.insertReturning('drivers', {
                      'ref_code': ref,
                      'full_name': nameCtrl.text.trim(),
                      'plate_number': plateCtrl.text.trim(),
                      'alt_guarantee_approved': altApproved,
                      'status': 'pending_alt_review',
                    });

                    if (created != null) {
                      final rec = DriverRecord.fromJson(created);
                      setState(() {
                        _drivers.insert(0, rec);
                        _selectedDriverId = rec.id;
                        _lastSyncStatus = 'تم إنشاء السائق في Supabase';
                      });
                      if (ctx.mounted) Navigator.pop(ctx);
                      _showSnack('تم حفظ السائق ($ref) وربطه للتفعيل');
                    } else {
                      if (ctx.mounted) Navigator.pop(ctx);
                      _showSnack(
                        'تعذر الحفظ في Supabase (تحقق من سياسة INSERT في RLS)',
                        color: Colors.orangeAccent,
                      );
                    }
                  },
                  icon: const Icon(Icons.cloud_upload),
                  label: const Text('حفظ الطلب في Supabase'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(String msg, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color ?? MasarAlmahraApp.emerald,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildActivationTab(),
      _buildDriversListTab(),
      _buildEnvironmentTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('مسار المهرة — تفعيل السائقين'),
        actions: [
          IconButton(
            onPressed: _refreshDriversFromSupabase,
            tooltip: 'تحديث من Supabase',
            icon: _isSyncingDrivers
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
          ),
          IconButton(
            onPressed: _openRegisterDriverSheet,
            tooltip: 'تسجيل سائق',
            icon: const Icon(Icons.person_add_alt_1),
          ),
        ],
      ),
      body: pages[_selectedTab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: MasarAlmahraApp.cardDark,
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) => setState(() => _selectedTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.vpn_key_outlined),
            selectedIcon: Icon(Icons.vpn_key),
            label: 'التفعيل',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'السائقون',
          ),
          NavigationDestination(
            icon: Icon(Icons.dns_outlined),
            selectedIcon: Icon(Icons.dns),
            label: 'الحالة',
          ),
        ],
      ),
    );
  }

  Widget _buildActivationTab() {
    final selected = _drivers.firstWhere(
      (d) => d.id == _selectedDriverId,
      orElse: () => _drivers.first,
    );

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          child: SwitchListTile(
            value: _driverOnline,
            onChanged: (v) => setState(() => _driverOnline = v),
            title: Text(_driverOnline ? 'متصل ونشط' : 'غير متصل'),
            subtitle: Text('السائق المحدد: ${selected.driver} (${selected.ref})'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'تفعيل الحساب عبر RPC الحقيقي',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: MasarAlmahraApp.gold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _drivers.any((d) => d.id == _selectedDriverId)
                      ? _selectedDriverId
                      : _drivers.first.id,
                  decoration: const InputDecoration(
                    labelText: 'اختر السائق من القائمة',
                    border: OutlineInputBorder(),
                  ),
                  items: _drivers
                      .map(
                        (d) => DropdownMenuItem<String>(
                          value: d.id,
                          child: Text('${d.driver} • ${d.state}'),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedDriverId = v),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'كود التفعيل (مثال: MHR-TEST-2026)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _isActivating ? null : _activateSelectedDriver,
                    icon: _isActivating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.verified_user),
                    label: const Text('تحقق وتفعيل الكود الآن'),
                  ),
                ),
                if (_lastActivationMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _lastActivationMessage!,
                    style: const TextStyle(color: MasarAlmahraApp.gold),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDriversListTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _drivers.length,
      itemBuilder: (context, i) {
        final d = _drivers[i];
        final isSelected = d.id == _selectedDriverId;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            selected: isSelected,
            title: Text('${d.driver} (${d.ref})'),
            subtitle: Text(
              'الحالة: ${d.state} • متبقي: ${d.daysLeft} يوم\nID: ${d.id ?? "محلي"}',
            ),
            isThreeLine: true,
            trailing: FilledButton.tonal(
              onPressed: () => setState(() {
                _selectedDriverId = d.id;
                _selectedTab = 0;
              }),
              child: const Text('تحديد'),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEnvironmentTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'حالة الربط الحي مع Supabase',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: MasarAlmahraApp.gold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('URL: $_supabaseUrl'),
                Text(
                  'Anon Key configured: ${_supabaseAnonKey.isNotEmpty ? "Yes" : "No"}',
                ),
                Text('آخر مزامنة: $_lastSyncStatus'),
                Text('وضع السائق: $_isDriverMode'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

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
          Positioned.fill(
            child: CustomPaint(painter: _SplashRoadPainter()),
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
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x550FA37F),
                                    blurRadius: 24,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: CustomPaint(
                                painter: _MasarMarkPainter(),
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
                                shadows: [
                                  Shadow(
                                    color: Color(0x88000000),
                                    blurRadius: 10,
                                  ),
                                ],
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
                                shadows: [
                                  Shadow(
                                    color: Color(0x99E5C17A),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const SizedBox(
                              width: 44,
                              height: 44,
                              child: CircularProgressIndicator(
                                strokeWidth: 3.5,
                                color: MasarAlmahraApp.emerald,
                                backgroundColor: Color(0x33E5C17A),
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
                            const Text(
                              'Securely Loading...',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'مكتب رحاب طيبة بالتنسيق مع إدارة المرور',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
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

class _MasarMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = MasarAlmahraApp.emerald
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Path()
      ..moveTo(size.width * 0.5, size.height * 0.84)
      ..lineTo(size.width * 0.5, size.height * 0.52);

    final leftBranch = Path()
      ..moveTo(size.width * 0.5, size.height * 0.56)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.44,
        size.width * 0.26,
        size.height * 0.22,
      );

    final rightBranch = Path()
      ..moveTo(size.width * 0.5, size.height * 0.56)
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.44,
        size.width * 0.74,
        size.height * 0.22,
      );

    canvas.drawPath(center, road);
    canvas.drawPath(leftBranch, road);
    canvas.drawPath(rightBranch, road);

    final dash = Paint()
      ..color = MasarAlmahraApp.gold
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.79),
      Offset(size.width * 0.5, size.height * 0.61),
      dash,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SplashRoadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0x000FA37F),
          Color(0x550FA37F),
          Color(0x22E5C17A),
          Color(0x00071613),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 26
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final road = Path()
      ..moveTo(size.width * 0.52, 0)
      ..cubicTo(
        size.width * 0.72,
        size.height * 0.22,
        size.width * 0.25,
        size.height * 0.44,
        size.width * 0.5,
        size.height * 0.72,
      )
      ..lineTo(size.width * 0.5, size.height);
    canvas.drawPath(road, glow);

    final carGhost = Paint()
      ..color = const Color(0x16FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.5, size.height * 0.94),
          width: size.width * 0.76,
          height: 68,
        ),
        const Radius.circular(28),
      ),
      carGhost,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SupabaseBridge {
  SupabaseBridge({required this.url, required this.anonKey});

  final String url;
  final String anonKey;

  bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;

  Future<bool> insertRow(String table, Map<String, dynamic> body) async {
    if (!isConfigured) return false;
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/$table');
      final req = await client.postUrl(uri);
      req.headers.set('apikey', anonKey);
      req.headers.set('Authorization', 'Bearer $anonKey');
      req.headers.set('Content-Type', 'application/json');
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

  Future<bool> callRpc(String fnName, Map<String, dynamic> params) async {
    if (!isConfigured) return false;
    final client = HttpClient();
    try {
      final uri = Uri.parse('$url/rest/v1/rpc/$fnName');
      final req = await client.postUrl(uri);
      req.headers.set('apikey', anonKey);
      req.headers.set('Authorization', 'Bearer $anonKey');
      req.headers.set('Content-Type', 'application/json');
      req.add(utf8.encode(jsonEncode(params)));
      final res = await req.close().timeout(const Duration(seconds: 8));
      await res.drain<void>();
      return res.statusCode >= 200 && res.statusCode < 300;
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }
}

class SoumRequest {
  SoumRequest({
    required this.id,
    required this.from,
    required this.to,
    required this.price,
    required this.bids,
    required this.status,
    required this.pin,
    required this.activeTrip,
    required this.rated,
    required this.driverName,
    required this.carModel,
    required this.rating,
  });

  final String id;
  final String from;
  final String to;
  int price;
  int bids;
  String status;
  String pin;
  bool activeTrip;
  bool rated;
  final String driverName;
  final String carModel;
  final double rating;
}

class ReportItem {
  ReportItem({
    required this.title,
    required this.type,
    required this.location,
    required this.status,
    required this.deliveryNote,
  });

  final String title;
  final String type;
  final String location;
  String status;
  String deliveryNote;
}

class DriverCodeItem {
  DriverCodeItem({
    this.id,
    required this.ref,
    required this.driver,
    required this.code,
    required this.traffic,
    required this.state,
    required this.daysLeft,
  });

  final String? id;
  final String ref;
  final String driver;
  final String code;
  final String traffic;
  String state;
  final int daysLeft;
}

class RatingTicketItem {
  RatingTicketItem({
    required this.tripId,
    required this.stars,
    required this.chips,
    required this.note,
    required this.isTicket,
  });

  final String tripId;
  final int stars;
  final String chips;
  final String note;
  final bool isTicket;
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
  int _lastCheckpointTab = 0;
  bool _isDriverMode = false;
  bool _lastCheckpointDriverMode = false;
  bool _driverOnline = true;
  bool _dhikrAudioEnabled = true;
  int _proposedSoum = 2500;
  int _adminSection = 0;
  String _lastSyncStatus = 'جاهز للمزامنة';
  String _driverActivationCode = '';

  final List<SoumRequest> _soumRequests = [
    SoumRequest(
      id: 'SM-101',
      from: 'مكاج الجفاف - الغيضة - المهرة',
      to: 'ميناء نشطون',
      price: 3000,
      bids: 3,
      status: 'تم قبول السوم بنجاح!',
      pin: '4821',
      activeTrip: true,
      rated: false,
      driverName: 'صلاح السعدي - أخ رشاد السعدي',
      carModel: 'تويوتا كورولا 2018',
      rating: 4.9,
    ),
    SoumRequest(
      id: 'SM-102',
      from: 'قشن',
      to: 'الغيضة - المستشفى',
      price: 2500,
      bids: 2,
      status: 'مفتوح للعروض',
      pin: '',
      activeTrip: false,
      rated: false,
      driverName: 'أحمال • 1045 - المهرة',
      carModel: 'تويوتا كورولا',
      rating: 4.5,
    ),
    SoumRequest(
      id: 'SM-105',
      from: 'الجحي',
      to: 'نقطة الوديان',
      price: 2000,
      bids: 2,
      status: 'مفتوح للعروض',
      pin: '',
      activeTrip: false,
      rated: false,
      driverName: 'أحمال',
      carModel: 'تويوتا كورولا',
      rating: 4.8,
    ),
  ];

  final List<String> _cities = const [
    'المهرة',
    'المكلا',
    'عدن',
    'صنعاء',
    'تعز',
    'مأرب',
    'لحج',
    'أبين',
  ];
  String _fromCity = 'المهرة';
  String _toCity = 'عدن';
  int _seats = 2;
  String? _bookingMessage;

  final List<ReportItem> _reports = [
    ReportItem(
      title: 'تليفون ردمي',
      type: 'مفقودات',
      location: 'المهرة',
      status: 'نشط',
      deliveryNote: '',
    ),
    ReportItem(
      title: 'تجمع مياه سيول خفيف على المنعطف',
      type: 'طوارئ الطرق',
      location: 'طريق الغيضة - حصوين',
      status: 'تنبيه',
      deliveryNote: '',
    ),
    ReportItem(
      title: 'حقيبة سفر صغيرة قرب محطة الانطلاق',
      type: 'مفقودات',
      location: 'الغيضة',
      status: 'متابعة',
      deliveryNote: 'تم التسليم في نقطة الاستلام المعتمدة',
    ),
    ReportItem(
      title: 'مطعم ومخبز الساحل - متاح حتى منتصف الليل',
      type: 'خدمات',
      location: 'شارع المطار، الغيضة',
      status: 'نشط',
      deliveryNote: '',
    ),
  ];

  final List<DriverCodeItem> _driverCodes = [
    DriverCodeItem(
      ref: 'DRV-1045',
      driver: 'صلاح رشاد السعدي',
      code: '0066186',
      traffic: 'معتمد مرورياً (رقم 4082)',
      state: 'مفعل',
      daysLeft: 12,
    ),
    DriverCodeItem(
      ref: 'DRV-1002',
      driver: 'سالم بن حبتور',
      code: 'MHR-3105',
      traffic: 'معتمد مرورياً',
      state: 'pending_alt_review',
      daysLeft: 3,
    ),
  ];

  final List<RatingTicketItem> _ratingsAndTickets = [];
  final List<String> _sosLogs = [];

  final List<String> _dhikrList = const [
    'سبحان الله وبحمده، أستغفر الله.. في أمان الله ورعايته',
    'سبحان الذي سخّر لنا هذا وما كنا له مقرنين',
    'اللهم إنا نسألك في سفرنا هذا البر والتقوى',
  ];
  int _dhikrIndex = 0;

  void _saveCheckpoint() {
    _lastCheckpointTab = _selectedTab;
    _lastCheckpointDriverMode = _isDriverMode;
  }

  void _resumeCheckpoint() {
    setState(() {
      _selectedTab = _lastCheckpointTab;
      _isDriverMode = _lastCheckpointDriverMode;
    });
    _showSnack('تمت المتابعة من آخر نقطة توقف');
  }

  void _showSnack(String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? MasarAlmahraApp.emerald,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _triggerSosAlert() async {
    final now = TimeOfDay.now().format(context);
    setState(() {
      _sosLogs.insert(0, 'SOS ($now) - بث الموقع للإدارة وبوابة المرور');
      _saveCheckpoint();
    });

    final ok = await _bridge.insertRow('sos_alerts', {
      'notes': 'تنبيه SOS فوري ($now) من تطبيق مسار المهرة',
      'resolved': false,
    });
    if (mounted) {
      setState(() {
        _lastSyncStatus = ok ? 'تم إرسال SOS إلى Supabase' : 'حُفظ SOS محليًا';
      });
    }

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: MasarAlmahraApp.cardDark,
        title: const Row(
          children: [
            Icon(Icons.emergency, color: Colors.redAccent),
            SizedBox(width: 8),
            Text('تنبيه طوارئ SOS'),
          ],
        ),
        content: Text(
          ok
              ? 'تم إرسال بث الموقع الفوري إلى Supabase وغرفة العمليات.'
              : 'تم تسجيل التنبيه محليًا (تحقق من الاتصال أو المفتاح لمزامنة السحابة).',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _openVerificationSheet() {
    final nameCtrl = TextEditingController(text: 'صلاح رشاد السعدي');
    final phoneCtrl = TextEditingController(text: '+967 71XXXXXXX');
    final cityCtrl = TextEditingController(text: 'الغيضة - المهرة');
    final carCtrl = TextEditingController(text: 'تويوتا كورولا - 2018');
    final plateCtrl = TextEditingController(text: '8502 / مؤقت المهرة (أو سند جمركي)');
    String guaranteeType = 'ضمانة تجارية معتمدة / كفالة (بديل الرخصة)';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: MasarAlmahraApp.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 18,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'تسجيل المرّن والضمانات المعتمدة',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: MasarAlmahraApp.gold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'قبول الضمان والوثائق البديلة • بدون بريد إلكتروني',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'الاسم الكامل (مطابق للهوية)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(
                    labelText: 'رقم الهاتف (التحقق برمز SMS) • Verified',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: cityCtrl,
                  decoration: const InputDecoration(
                    labelText: 'المدينة والمديرية',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: carCtrl,
                  decoration: const InputDecoration(
                    labelText: 'نوع وموديل المركبة',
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
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: guaranteeType,
                  decoration: const InputDecoration(
                    labelText: 'رخصة المركبة أو الوثيقة البديلة',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'ضمانة تجارية معتمدة / كفالة (بديل الرخصة)',
                      child: Text('ضمانة تجارية معتمدة / كفالة (بديل الرخصة)'),
                    ),
                    DropdownMenuItem(
                      value: 'رخصة المركبة أو سند جمركي مؤقت',
                      child: Text('رخصة المركبة أو سند جمركي مؤقت'),
                    ),
                  ],
                  onChanged: (v) =>
                      setModalState(() => guaranteeType = v ?? guaranteeType),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      final refId = 'DRV-${1046 + _driverCodes.length}';
                      final fullName = nameCtrl.text.trim().isEmpty
                          ? 'سائق جديد'
                          : nameCtrl.text.trim();
                      final code = 'MHR-${5000 + _driverCodes.length}';

                      setState(() {
                        _driverCodes.insert(
                          0,
                          DriverCodeItem(
                            ref: refId,
                            driver: fullName,
                            code: code,
                            traffic: guaranteeType,
                            state: 'pending_alt_review',
                            daysLeft: 30,
                          ),
                        );
                        _saveCheckpoint();
                      });

                      final ok = await _bridge.insertRow('drivers', {
                        'ref_code': refId,
                        'full_name': fullName,
                        'plate_number': plateCtrl.text.trim(),
                        'alt_guarantee_approved': true,
                        'status': 'pending_alt_review',
                      });
                      if (mounted) {
                        setState(() {
                          _lastSyncStatus = ok
                              ? 'تم حفظ طلب السائق في Supabase'
                              : 'تم حفظ طلب السائق محليًا';
                        });
                      }
                      if (ctx.mounted) Navigator.pop(ctx);
                      _showSnack('إرسال طلب التحقق والضمانة ($refId)');
                    },
                    icon: const Icon(Icons.verified),
                    label: const Text('إرسال طلب التحقق والضمانة'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openRatingDialog(int index) {
    final trip = _soumRequests[index];
    int stars = 5;
    final chips = [
      'التزم بالسوم المتفق عليه',
      'قيادة هادئة',
      'نظافة المركبة',
      'تأخر في الوصول',
    ];
    final selected = <String>{'التزم بالسوم المتفق عليه'};
    final noteCtrl = TextEditingController();
    bool safetyTicket = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: MasarAlmahraApp.cardDark,
          title: Text('تقييم الرحلة ${trip.id}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    final v = i + 1;
                    return IconButton(
                      onPressed: () => setModalState(() => stars = v),
                      icon: Icon(
                        v <= stars ? Icons.star : Icons.star_border,
                        color: MasarAlmahraApp.gold,
                      ),
                    );
                  }),
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: chips.map((c) {
                    final active = selected.contains(c);
                    return FilterChip(
                      label: Text(c),
                      selected: active,
                      onSelected: (val) {
                        setModalState(() {
                          if (val) {
                            selected.add(c);
                          } else {
                            selected.remove(c);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    hintText: 'ملاحظة خاصة...',
                    border: OutlineInputBorder(),
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: safetyTicket,
                  onChanged: (v) =>
                      setModalState(() => safetyTicket = v ?? false),
                  title: const Text(
                    'تحويل لتذكرة مراجعة سلامة',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () async {
                final isTicket = safetyTicket || stars <= 2;
                final chipsText = selected.join('، ');
                final noteText = noteCtrl.text.trim();

                setState(() {
                  trip.rated = true;
                  _ratingsAndTickets.insert(
                    0,
                    RatingTicketItem(
                      tripId: trip.id,
                      stars: stars,
                      chips: chipsText,
                      note: noteText,
                      isTicket: isTicket,
                    ),
                  );
                  _saveCheckpoint();
                });

                final ok = await _bridge.insertRow('ratings_notes', {
                  'stars': stars,
                  'chips': chipsText,
                  'note': noteText,
                  'is_ticket': isTicket,
                  'auto_reply': isTicket
                      ? 'تم استلام بلاغك رسميًا وتحويله إلى تذكرة مراجعة خاصة.'
                      : 'شكرًا لتقييمك، تم حفظه في سجل الثقة.',
                });
                if (mounted) {
                  setState(() {
                    _lastSyncStatus = ok
                        ? 'تم حفظ التقييم في Supabase'
                        : 'تم حفظ التقييم محليًا';
                  });
                }

                if (ctx.mounted) Navigator.pop(ctx);
                _showSnack(
                  isTicket
                      ? 'تم تحويل البلاغ إلى تذكرة مراجعة خاصة.'
                      : 'شكرًا لتقييمك! تم حفظه في سجل الثقة.',
                );
              },
              child: const Text('إرسال'),
            ),
          ],
        ),
      ),
    );
  }

  void _openDeliveryNoteDialog(int index) {
    final ctrl = TextEditingController(text: _reports[index].deliveryNote);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: MasarAlmahraApp.cardDark,
        title: const Text('إضافة ملاحظة تسليم'),
        content: TextField(
          controller: ctrl,
          maxLines: 2,
          decoration: const InputDecoration(
            hintText: 'مثال: تم التسليم في نقطة الاستلام المعتمدة',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () async {
              final note = ctrl.text.trim();
              setState(() {
                _reports[index].deliveryNote = note;
                _reports[index].status = 'تم التسليم';
                _saveCheckpoint();
              });

              final ok = await _bridge.insertRow('lost_items', {
                'title': _reports[index].title,
                'location': _reports[index].location,
                'delivery_note': note,
                'status': 'delivered',
              });
              if (mounted) {
                setState(() {
                  _lastSyncStatus = ok
                      ? 'تمت مزامنة التسليم مع Supabase'
                      : 'تم حفظ التسليم محليًا';
                });
              }

              if (ctx.mounted) Navigator.pop(ctx);
              _showSnack('تم تحديث ملاحظة التسليم');
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _isDriverMode ? _buildDriverSoumScreen() : _buildRiderSoumScreen(),
      _buildTravelScreen(),
      _buildServicesScreen(),
      _buildAdminCommandScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.alt_route, color: MasarAlmahraApp.emerald),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مسار المهرة',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  _isDriverMode ? 'واجهة السائق' : 'طريقك آمن وسومك أوضح',
                  style: const TextStyle(
                    fontSize: 11,
                    color: MasarAlmahraApp.gold,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _openVerificationSheet,
            tooltip: 'التحقق والضمان',
            icon: const Icon(Icons.badge_outlined),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment<bool>(value: false, label: Text('راكب')),
                ButtonSegment<bool>(value: true, label: Text('سائق')),
              ],
              selected: {_isDriverMode},
              onSelectionChanged: (sel) {
                setState(() {
                  _isDriverMode = sel.first;
                  _saveCheckpoint();
                });
              },
            ),
          ),
        ],
      ),
      body: pages[_selectedTab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: MasarAlmahraApp.cardDark,
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) {
          setState(() {
            _selectedTab = i;
            _saveCheckpoint();
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.local_taxi_outlined),
            selectedIcon: const Icon(Icons.local_taxi),
            label: _isDriverMode ? 'الطلبات' : 'الرحلات',
          ),
          NavigationDestination(
            icon: const Icon(Icons.departure_board_outlined),
            selectedIcon: const Icon(Icons.departure_board),
            label: _isDriverMode ? 'الاشتراكات' : 'سفر المدن',
          ),
          NavigationDestination(
            icon: const Icon(Icons.inventory_2_outlined),
            selectedIcon: const Icon(Icons.inventory_2),
            label: _isDriverMode ? 'البلاغات' : 'المفقودات',
          ),
          NavigationDestination(
            icon: const Icon(Icons.admin_panel_settings_outlined),
            selectedIcon: const Icon(Icons.admin_panel_settings),
            label: _isDriverMode ? 'حسابي' : 'الإدارة',
          ),
        ],
      ),
    );
  }

  Widget _buildMapCard({required bool showSos}) {
    return Container(
      height: 175,
      decoration: BoxDecoration(
        color: const Color(0xFF0E2622),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF1F473F)),
      ),
      child: Stack(
        children: [
          CustomPaint(
            size: const Size(double.infinity, 175),
            painter: _GridMapPainter(),
          ),
          const Positioned(
            top: 12,
            right: 12,
            child: Chip(
              avatar: Icon(Icons.radar, size: 16, color: MasarAlmahraApp.emerald),
              label: Text('خريطة المهرة الحية • الغيضة'),
            ),
          ),
          if (showSos)
            Positioned(
              top: 12,
              left: 12,
              child: FilledButton.icon(
                onPressed: _triggerSosAlert,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFD32F2F),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.emergency, size: 18),
                label: const Text('SOS طوارئ'),
              ),
            ),
          const Positioned(
            bottom: 12,
            right: 14,
            child: Row(
              children: [
                Icon(Icons.directions_car, color: MasarAlmahraApp.gold, size: 22),
                SizedBox(width: 6),
                Text(
                  '4 مركبات قريبة',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiderSoumScreen() {
    final acceptedTrip = _soumRequests.first;

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        if (_lastCheckpointTab != _selectedTab ||
            _lastCheckpointDriverMode != _isDriverMode)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton.icon(
              onPressed: _resumeCheckpoint,
              icon: const Icon(Icons.history),
              label: const Text('متابعة من حيث توقفت'),
            ),
          ),
        _buildMapCard(showSos: true),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'أدخل سومك المقترح',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: MasarAlmahraApp.bgDark,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF234A42)),
                        ),
                        child: Text(
                          '$_proposedSoum ر.ي | YER',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: MasarAlmahraApp.gold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      onPressed: () => setState(
                        () => _proposedSoum =
                            (_proposedSoum - 500).clamp(1000, 50000),
                      ),
                      icon: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 4),
                    IconButton.filled(
                      onPressed: () => setState(() => _proposedSoum += 500),
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFF102E28),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: MasarAlmahraApp.emerald,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'تم قبول السوم بنجاح!',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: MasarAlmahraApp.gold,
                        ),
                      ),
                    ),
                    Switch(
                      value: _dhikrAudioEnabled,
                      onChanged: (v) => setState(() => _dhikrAudioEnabled = v),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'صوت الأذكار والتوعية: ${_dhikrList[_dhikrIndex]}',
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'الطريق: ${acceptedTrip.driverName} • المسافر: أحمد بن علي • ${acceptedTrip.price} ر.ي',
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => setState(
                          () => _dhikrIndex =
                              (_dhikrIndex + 1) % _dhikrList.length,
                        ),
                        icon: const Icon(Icons.graphic_eq, size: 18),
                        label: const Text('ذكر التالي'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _showSnack('بدء الرحلة بأمان'),
                        child: const Text('بدء الرحلة'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'عروض السائقين الواردة',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        ...List.generate(_soumRequests.length, (i) {
          final item = _soumRequests[i];
          final accepted = item.pin.isNotEmpty;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: MasarAlmahraApp.bgDark,
                child: Text(
                  item.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    color: MasarAlmahraApp.gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              title: Text('${item.driverName} • ${item.carModel}'),
              subtitle: Text(
                '${item.from} ← ${item.to}\n${item.price} ر.ي ${accepted ? "• PIN: ${item.pin}" : ""}',
              ),
              isThreeLine: true,
              trailing: accepted
                  ? (item.rated
                        ? const Chip(label: Text('مقيّمة'))
                        : FilledButton.tonal(
                            onPressed: () => _openRatingDialog(i),
                            child: const Text('تقييم'),
                          ))
                  : FilledButton(
                      onPressed: () {
                        setState(() {
                          item.pin = '${4100 + i * 73}';
                          item.status = 'تم قبول السوم بنجاح!';
                          item.activeTrip = true;
                          _saveCheckpoint();
                        });
                        _showSnack('تم قبول السوم وتثبيت PIN الرحلة');
                      },
                      child: const Text('قبول'),
                    ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDriverSoumScreen() {
    final activeDriver = _driverCodes.first;
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          child: SwitchListTile(
            value: _driverOnline,
            onChanged: (v) => setState(() => _driverOnline = v),
            title: Text(
              _driverOnline ? 'متصل ونشط' : 'غير متصل',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Online & Active — استقبال طلبات السوم'),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFF0E332B),
          child: ListTile(
            leading: const Icon(
              Icons.verified,
              color: MasarAlmahraApp.emerald,
              size: 32,
            ),
            title: const Text(
              'اشتراك ساري',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: MasarAlmahraApp.gold,
              ),
            ),
            subtitle: Text(
              'باقي ${activeDriver.daysLeft} يومًا • كود التفعيل: ${activeDriver.code}',
            ),
            trailing: FilledButton.tonal(
              onPressed: _openVerificationSheet,
              child: const Text('تسجيل سائق'),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'حالة الطلب والاعتماد الأمني (DRV-1045)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: MasarAlmahraApp.gold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('• الطلب مرسل — مطابقة وثائق المرور ✓'),
                const Text('• الفحص الجنائي / الأمني — معتمد ✓'),
                const SizedBox(height: 10),
                TextField(
                  onChanged: (v) => _driverActivationCode = v.trim(),
                  decoration: const InputDecoration(
                    labelText: 'أدخل كود التفعيل (الصادر من الإدارة)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      final code = _driverActivationCode.isEmpty
                          ? activeDriver.code
                          : _driverActivationCode;
                      setState(() {
                        _driverOnline = true;
                        _saveCheckpoint();
                      });
                      final ok = await _bridge.callRpc(
                        'activate_driver_with_code',
                        {'p_code': code},
                      );
                      if (mounted) {
                        setState(() {
                          _lastSyncStatus = ok
                              ? 'تم تفعيل الحساب عبر RPC'
                              : 'تم تفعيل الحساب محليًا';
                        });
                      }
                      _showSnack('تفعيل الحساب والبدء ($code)');
                    },
                    icon: const Icon(Icons.lock_open),
                    label: const Text('تفعيل الحساب والبدء'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'طلبات الركاب الحالية',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        ...List.generate(_soumRequests.length, (i) {
          final item = _soumRequests[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${item.id} • ${item.price} ر.ي',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: MasarAlmahraApp.gold,
                        ),
                      ),
                      Chip(label: Text(item.status)),
                    ],
                  ),
                  Text('${item.from} ← ${item.to}'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              item.price += 500;
                              item.bids += 1;
                              _saveCheckpoint();
                            });
                            _showSnack('تقديم عرض سوم بديل');
                          },
                          child: const Text('تقديم عرض سوم بديل'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            setState(() {
                              item.pin = '${6100 + i * 37}';
                              item.status = 'بدء الرحلة';
                              _saveCheckpoint();
                            });
                            _showSnack('تم قبول الطلب وتوليد PIN');
                          },
                          child: const Text('قبول'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTravelScreen() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'حجز السفريات بين المدن',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _fromCity,
                  decoration: const InputDecoration(
                    labelText: 'مدينة الانطلاق',
                    border: OutlineInputBorder(),
                  ),
                  items: _cities
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _fromCity = v ?? _fromCity),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _toCity,
                  decoration: const InputDecoration(
                    labelText: 'مدينة الوصول',
                    border: OutlineInputBorder(),
                  ),
                  items: _cities
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _toCity = v ?? _toCity),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('عدد المقاعد:'),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _seats > 1
                              ? () => setState(() => _seats--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('$_seats'),
                        IconButton(
                          onPressed: () => setState(() => _seats++),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        _bookingMessage =
                            'تم تسجيل طلب حجز ($_seats مقعد) من $_fromCity إلى $_toCity.';
                        _saveCheckpoint();
                      });
                    },
                    child: const Text('تأكيد الحجز'),
                  ),
                ),
                if (_bookingMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _bookingMessage!,
                    style: const TextStyle(color: MasarAlmahraApp.emerald),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServicesScreen() {
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _reports.length,
      itemBuilder: (context, i) {
        final item = _reports[i];
        final isLost = item.type == 'مفقودات';
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('${item.type} • ${item.location}'),
                        ],
                      ),
                    ),
                    Chip(label: Text(item.status)),
                  ],
                ),
                if (item.deliveryNote.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    'ملاحظة التسليم: ${item.deliveryNote}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: MasarAlmahraApp.emerald,
                    ),
                  ),
                ],
                if (isLost)
                  TextButton.icon(
                    onPressed: () => _openDeliveryNoteDialog(i),
                    icon: const Icon(Icons.note_add_outlined, size: 18),
                    label: const Text('إضافة ملاحظة تسليم'),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAdminCommandScreen() {
    final keyConfigured = _supabaseAnonKey.isNotEmpty ? 'Yes' : 'No';
    final tickets = _ratingsAndTickets.where((e) => e.isTicket).length;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 720;
        final sidebarItems = [
          'لوحة المشرف العام',
          'توليد أكواد التفعيل',
          'إدارة السائقين والاشتراكات',
          'تنسيق بوابات المرور',
          'الرحلات والسوم المباشر',
          'المفقودات والشكاوى',
          'إعلانات وعروض المطاعم',
          'الحسابات والمالية',
        ];

        final content = ListView(
          padding: const EdgeInsets.all(14),
          children: [
            const Text(
              'الإدارة العامة والتحكم الشامل',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: MasarAlmahraApp.gold,
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: isWide ? 4 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.45,
              children: [
                _KpiCard(
                  title: 'السائقين النشطين',
                  value: '142',
                  icon: Icons.verified_user,
                  color: MasarAlmahraApp.emerald,
                ),
                _KpiCard(
                  title: 'أكواد التفعيل والاشتراكات',
                  value: '84 / 120',
                  icon: Icons.vpn_key,
                  color: MasarAlmahraApp.gold,
                ),
                _KpiCard(
                  title: 'طلبات بانتظار اعتماد المرور',
                  value: '18',
                  icon: Icons.local_police,
                  color: Colors.orangeAccent,
                ),
                _KpiCard(
                  title: 'إعلانات وعروض التجار',
                  value: '32 متجرًا',
                  icon: Icons.storefront,
                  color: Colors.lightBlueAccent,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildMapCard(showSos: false),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'مراجعة السائقين وإصدار الأكواد',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: _openVerificationSheet,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('إصدار كود تفعيل'),
                        ),
                      ],
                    ),
                    const Divider(),
                    ...List.generate(_driverCodes.length, (i) {
                      final d = _driverCodes[i];
                      final active = d.state == 'مفعل';
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('${d.driver} (${d.code})'),
                        subtitle: Text(
                          '${d.ref} • ${d.traffic} • متبقي ${d.daysLeft} يوم',
                        ),
                        trailing: FilledButton(
                          onPressed: () async {
                            final nextState =
                                active ? 'pending_traffic' : 'مفعل';
                            setState(() {
                              d.state = nextState;
                              _saveCheckpoint();
                            });
                            if (!active && d.id != null) {
                              final ok = await _bridge.callRpc(
                                'activate_driver_with_code',
                                {'p_driver_id': d.id, 'p_code': d.code},
                              );
                              if (mounted) {
                                setState(() {
                                  _lastSyncStatus = ok
                                      ? 'تم التفعيل عبر RPC في Supabase'
                                      : 'تم التفعيل محليًا';
                                });
                              }
                            }
                          },
                          child: Text(active ? 'مفعل' : 'تفعيل RPC'),
                        ),
                      );
                    }),
                  ],
                ),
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
                      'حالة الربط والبيئة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text('Supabase URL: $_supabaseUrl'),
                    Text('Anon Key configured: $keyConfigured'),
                    Text('آخر مزامنة: $_lastSyncStatus'),
                    Text('بلاغات SOS وتذاكر: ${_sosLogs.length + tickets}'),
                    const Text('تسجيل الدخول: بدون بريد إلكتروني'),
                    const SizedBox(height: 8),
                    const Text(
                      'ورشة أبوعلي الرقمية — المهرة | الدعم: 771266717',
                      style: TextStyle(color: MasarAlmahraApp.gold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );

        if (!isWide) return content;

        return Row(
          children: [
            SizedBox(
              width: 240,
              child: Container(
                color: MasarAlmahraApp.cardDark,
                child: ListView.builder(
                  itemCount: sidebarItems.length,
                  itemBuilder: (ctx, idx) => ListTile(
                    selected: _adminSection == idx,
                    leading: const Icon(Icons.dashboard_customize),
                    title: Text(sidebarItems[idx]),
                    onTap: () => setState(() => _adminSection = idx),
                  ),
                ),
              ),
            ),
            Expanded(child: content),
          ],
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 12, color: Colors.white70),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(icon, color: color, size: 18),
              ],
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1B433B)
      ..strokeWidth = 1;

    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final roadPaint = Paint()
      ..color = const Color(0xFF0FA37F)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.15, size.height * 0.8)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.25,
        size.width * 0.85,
        size.height * 0.65,
      );
    canvas.drawPath(path, roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

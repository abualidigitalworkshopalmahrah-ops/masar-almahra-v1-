import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MasarAlmahraApp());
}

class MasarAlmahraApp extends StatelessWidget {
  const MasarAlmahraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسار المهرة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFFFFF),
          foregroundColor: Color(0xFF0D2B26),
          elevation: 0,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const HomeShell(),
    );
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
    required this.ref,
    required this.driver,
    required this.code,
    required this.traffic,
    required this.state,
    required this.daysLeft,
  });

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

  int _selectedTab = 0;
  int _lastCheckpointTab = 0;
  bool _isDriverMode = false;
  bool _lastCheckpointDriverMode = false;

  final List<SoumRequest> _soumRequests = [
    SoumRequest(
      id: 'SM-101',
      from: 'الغيضة - السوق المركزي',
      to: 'ميناء نشطون',
      price: 4500,
      bids: 3,
      status: 'تم اعتماد السوم',
      pin: '4821',
      activeTrip: true,
      rated: false,
    ),
    SoumRequest(
      id: 'SM-102',
      from: 'قشن',
      to: 'الغيضة - المستشفى',
      price: 7000,
      bids: 2,
      status: 'مفتوح للعروض',
      pin: '',
      activeTrip: false,
      rated: false,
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
      ref: 'DRV-1001',
      driver: 'سالم بن مبارك',
      code: 'MHR-8492',
      traffic: 'مطابق لبيانات المرور',
      state: 'مفعل',
      daysLeft: 18,
    ),
    DriverCodeItem(
      ref: 'DRV-1002',
      driver: 'عوض سعيد',
      code: 'MHR-3105',
      traffic: 'بانتظار مراجعة الضمان',
      state: 'pending_alt_review',
      daysLeft: 3,
    ),
  ];

  final List<RatingTicketItem> _ratingsAndTickets = [];
  final List<String> _sosLogs = [];

  final List<String> _dhikrList = const [
    'سبحان الذي سخّر لنا هذا وما كنا له مقرنين',
    'بسم الله توكلت على الله ولا حول ولا قوة إلا بالله',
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
        backgroundColor: color ?? const Color(0xFF00695C),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _triggerSosAlert() {
    final now = TimeOfDay.now().format(context);
    setState(() {
      _sosLogs.insert(
        0,
        'تنبيه SOS فوري ($now) - بث الموقع للإدارة وبوابة المرور',
      );
      _saveCheckpoint();
    });
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.emergency, color: Colors.red),
            SizedBox(width: 8),
            Text('تم إرسال طوارئ SOS'),
          ],
        ),
        content: const Text(
          'تم تسجيل بث الموقع وإرسال تنبيه عاجل إلى الإدارة وبوابة المرور للتنسيق الميداني.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  void _openNewSoumDialog() {
    final fromController = TextEditingController();
    final toController = TextEditingController();
    final priceController = TextEditingController(text: '3000');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة طلب سوم جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: fromController,
                decoration: const InputDecoration(labelText: 'نقطة الانطلاق'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: toController,
                decoration: const InputDecoration(labelText: 'الوجهة'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'السوم المبدئي (ر.ي)'),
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
            onPressed: () {
              final from = fromController.text.trim();
              final to = toController.text.trim();
              final price = int.tryParse(priceController.text.trim()) ?? 2500;
              if (from.isEmpty || to.isEmpty) return;

              setState(() {
                final newId = 'SM-${106 + _soumRequests.length}';
                _soumRequests.insert(
                  0,
                  SoumRequest(
                    id: newId,
                    from: from,
                    to: to,
                    price: price,
                    bids: 0,
                    status: 'مفتوح للعروض',
                    pin: '',
                    activeTrip: false,
                    rated: false,
                  ),
                );
                _saveCheckpoint();
              });
              Navigator.pop(ctx);
              _showSnack('تم نشر طلب السوم الجديد بنجاح');
            },
            child: const Text('نشر الطلب'),
          ),
        ],
      ),
    );
  }

  void _openRatingDialog(int index) {
    final trip = _soumRequests[index];
    int stars = 5;
    final availableChips = [
      'التزم بالسوم المتفق عليه',
      'قيادة هادئة',
      'نظافة المركبة',
      'تأخر في الوصول',
    ];
    final selectedChips = <String>{'التزم بالسوم المتفق عليه'};
    final noteController = TextEditingController();
    bool isSafetyComplaint = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          title: Text('تقييم الرحلة ${trip.id}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('الخطوة 1: التقييم العام'),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    final value = i + 1;
                    return IconButton(
                      onPressed: () => setModalState(() => stars = value),
                      icon: Icon(
                        value <= stars ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: availableChips.map((chip) {
                    final isSelected = selectedChips.contains(chip);
                    return FilterChip(
                      label: Text(chip),
                      selected: isSelected,
                      onSelected: (val) {
                        setModalState(() {
                          if (val) {
                            selectedChips.add(chip);
                          } else {
                            selectedChips.remove(chip);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const Divider(height: 20),
                const Text('الخطوة 2: ملاحظة أو بلاغ خاص'),
                const SizedBox(height: 6),
                TextField(
                  controller: noteController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    hintText: 'اكتب ملاحظتك هنا...',
                    border: OutlineInputBorder(),
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: isSafetyComplaint,
                  onChanged: (val) =>
                      setModalState(() => isSafetyComplaint = val ?? false),
                  title: const Text(
                    'تحويل كبلاغ سلامة / تذكرة مراجعة خاصة',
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
              onPressed: () {
                setState(() {
                  trip.rated = true;
                  _ratingsAndTickets.insert(
                    0,
                    RatingTicketItem(
                      tripId: trip.id,
                      stars: stars,
                      chips: selectedChips.join('، '),
                      note: noteController.text.trim(),
                      isTicket: isSafetyComplaint || stars <= 2,
                    ),
                  );
                  _saveCheckpoint();
                });
                Navigator.pop(ctx);
                if (isSafetyComplaint || stars <= 2) {
                  _showSnack(
                    'تم استلام بلاغك رسميًا وتحويله إلى تذكرة مراجعة خاصة.',
                    color: Colors.orange.shade800,
                  );
                } else {
                  _showSnack('شكرًا لتقييمك! تم حفظه في سجل الثقة.');
                }
              },
              child: const Text('إرسال'),
            ),
          ],
        ),
      ),
    );
  }

  void _openNewReportDialog() {
    final titleController = TextEditingController();
    final locationController = TextEditingController(text: 'المهرة');
    String type = 'مفقودات';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          title: const Text('إضافة بلاغ أو خدمة'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: type,
                  decoration: const InputDecoration(labelText: 'التصنيف'),
                  items: const [
                    DropdownMenuItem(value: 'مفقودات', child: Text('مفقودات')),
                    DropdownMenuItem(
                      value: 'طوارئ الطرق',
                      child: Text('طوارئ الطرق'),
                    ),
                    DropdownMenuItem(value: 'خدمات', child: Text('خدمات')),
                  ],
                  onChanged: (val) =>
                      setModalState(() => type = val ?? 'مفقودات'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'العنوان / الوصف'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(labelText: 'الموقع'),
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
              onPressed: () {
                if (titleController.text.trim().isEmpty) return;
                setState(() {
                  _reports.insert(
                    0,
                    ReportItem(
                      title: titleController.text.trim(),
                      type: type,
                      location: locationController.text.trim(),
                      status: type == 'طوارئ الطرق' ? 'تنبيه' : 'نشط',
                      deliveryNote: '',
                    ),
                  );
                  _saveCheckpoint();
                });
                Navigator.pop(ctx);
                _showSnack('تم تسجيل البلاغ وإشعار الأطراف المعنية');
              },
              child: const Text('إرسال البلاغ'),
            ),
          ],
        ),
      ),
    );
  }

  void _openDeliveryNoteDialog(int index) {
    final controller = TextEditingController(text: _reports[index].deliveryNote);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة ملاحظة تسليم'),
        content: TextField(
          controller: controller,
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
            onPressed: () {
              setState(() {
                _reports[index].deliveryNote = controller.text.trim();
                _reports[index].status = 'تم التسليم';
                _saveCheckpoint();
              });
              Navigator.pop(ctx);
              _showSnack('تم تحديث ملاحظة التسليم بنجاح');
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _openNewDriverRequestDialog() {
    final nameController = TextEditingController();
    bool hasTrafficApproval = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          title: const Text('طلب انضمام سائق جديد'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'اسم السائق الكامل'),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: hasTrafficApproval,
                onChanged: (val) =>
                    setModalState(() => hasTrafficApproval = val),
                title: const Text(
                  'مطابقة مرورية جاهزة',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                final refId = 'DRV-${1003 + _driverCodes.length}';
                setState(() {
                  _driverCodes.insert(
                    0,
                    DriverCodeItem(
                      ref: refId,
                      driver: nameController.text.trim(),
                      code: 'MHR-${4000 + _driverCodes.length}',
                      traffic: hasTrafficApproval
                          ? 'بانتظار مطابقة المرور'
                          : 'بانتظار مراجعة الضمان البديل',
                      state: hasTrafficApproval
                          ? 'pending_traffic'
                          : 'pending_alt_review',
                      daysLeft: 30,
                    ),
                  );
                  _saveCheckpoint();
                });
                Navigator.pop(ctx);
                _showSnack('تم إنشاء الطلب برقم مرجعي $refId');
              },
              child: const Text('تقديم الطلب'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildSoumTab(),
      _buildTravelTab(),
      _buildServicesTab(),
      _buildAdminTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مسار المهرة',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'طريقك آمن وسومك أوضح',
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment<bool>(value: false, label: Text('راكب')),
                ButtonSegment<bool>(value: true, label: Text('سائق')),
              ],
              selected: {_isDriverMode},
              onSelectionChanged: (selection) {
                setState(() {
                  _isDriverMode = selection.first;
                  _saveCheckpoint();
                });
              },
            ),
          ),
        ],
      ),
      body: pages[_selectedTab],
      floatingActionButton: _selectedTab == 0 && !_isDriverMode
          ? FloatingActionButton.extended(
              onPressed: _openNewSoumDialog,
              icon: const Icon(Icons.add),
              label: const Text('سوم جديد'),
            )
          : _selectedTab == 2
              ? FloatingActionButton.extended(
                  onPressed: _openNewReportDialog,
                  icon: const Icon(Icons.campaign),
                  label: const Text('بلاغ جديد'),
                )
              : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) {
          setState(() {
            _selectedTab = i;
            _saveCheckpoint();
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car),
            label: 'السوم',
          ),
          NavigationDestination(
            icon: Icon(Icons.departure_board_outlined),
            selectedIcon: Icon(Icons.departure_board),
            label: 'السفريات',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'الخدمات',
          ),
          NavigationDestination(
            icon: Icon(Icons.verified_user_outlined),
            selectedIcon: Icon(Icons.verified_user),
            label: 'الإدارة',
          ),
        ],
      ),
    );
  }

  Widget _buildSoumTab() {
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
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF99EFE2),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isDriverMode
                          ? 'وضع السائق نشط — قدّم عرضك أو تابع الرحلة'
                          : 'وضع الراكب نشط — اطرح سومتك واختر العرض الأنسب',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF063B34),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'الذكر الآن: ${_dhikrList[_dhikrIndex]}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF063B34),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => setState(
                  () => _dhikrIndex = (_dhikrIndex + 1) % _dhikrList.length,
                ),
                tooltip: 'تحديث الذكر',
                icon: const Icon(Icons.volume_up, color: Color(0xFF063B34)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _triggerSosAlert,
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                icon: const Icon(Icons.emergency),
                label: const Text('طوارئ SOS'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _showSnack(
                  'تنبيه سرعة: تم رصد تجاوز الحد المسموح مؤقتًا في الرحلة.',
                  color: Colors.orange.shade800,
                ),
                icon: const Icon(Icons.speed),
                label: const Text('فحص السرعة'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...List.generate(_soumRequests.length, (i) {
          final item = _soumRequests[i];
          final hasPin = item.pin.isNotEmpty;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${item.id} • ${item.status}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${item.price} ر.ي',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00695C),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('من: ${item.from}'),
                  Text('إلى: ${item.to}'),
                  if (hasPin)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        'PIN الرحلة المعتمد: ${item.pin}',
                        style: const TextStyle(
                          color: Color(0xFF00695C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('العروض: ${item.bids}'),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              setState(() {
                                item.price += 500;
                                item.bids += 1;
                                _saveCheckpoint();
                              });
                            },
                            child: const Text('+500 سوم'),
                          ),
                          if (!hasPin)
                            FilledButton(
                              onPressed: () {
                                setState(() {
                                  item.status = 'تم اعتماد السوم';
                                  item.pin = '${4100 + i * 73}';
                                  item.activeTrip = true;
                                  _saveCheckpoint();
                                });
                                _showSnack(
                                  'تم اعتماد السوم وتثبيت PIN الرحلة تلقائيًا',
                                );
                              },
                              child: const Text('اعتماد'),
                            )
                          else if (!item.rated)
                            FilledButton.tonal(
                              onPressed: () => _openRatingDialog(i),
                              child: const Text('تقييم الرحلة'),
                            )
                          else
                            const Chip(label: Text('تم التقييم')),
                        ],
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

  Widget _buildTravelTab() {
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
                  decoration: const InputDecoration(labelText: 'مدينة الانطلاق'),
                  items: _cities
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _fromCity = v ?? _fromCity),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _toCity,
                  decoration: const InputDecoration(labelText: 'مدينة الوصول'),
                  items: _cities
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _toCity = v ?? _toCity),
                ),
                const SizedBox(height: 14),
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
                        Text('$_seats', style: const TextStyle(fontSize: 16)),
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
                    child: const Text('تأكيد طلب الحجز'),
                  ),
                ),
                if (_bookingMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _bookingMessage!,
                    style: const TextStyle(
                      color: Color(0xFF00695C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServicesTab() {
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
                          const SizedBox(height: 4),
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
                      color: Color(0xFF00695C),
                    ),
                  ),
                ],
                if (isLost) ...[
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => _openDeliveryNoteDialog(i),
                      icon: const Icon(Icons.note_add_outlined, size: 18),
                      label: const Text('إضافة ملاحظة تسليم'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAdminTab() {
    final keyConfigured = _supabaseAnonKey.isNotEmpty ? 'Yes' : 'No';
    final ticketsCount = _ratingsAndTickets.where((e) => e.isTicket).length;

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
                  'حالة الربط والبيئة',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),
                Text('Supabase URL: $_supabaseUrl'),
                Text('Anon Key configured: $keyConfigured'),
                const Text(
                  'تسجيل الدخول: بدون بريد إلكتروني (رقم الجوال/الهوية)',
                ),
                const SizedBox(height: 6),
                Text(
                  'تذاكر المراجعة الخاصة: $ticketsCount | تنبيهات SOS: ${_sosLogs.length}',
                ),
              ],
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'بوابة أكواد التفعيل والتحقق المروري',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _openNewDriverRequestDialog,
                      icon: const Icon(Icons.person_add, size: 18),
                      label: const Text('طلب جديد'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...List.generate(_driverCodes.length, (i) {
                  final d = _driverCodes[i];
                  final isActive = d.state == 'مفعل';
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('${d.driver} (${d.code})'),
                    subtitle: Text(
                      '${d.ref} • ${d.traffic} • متبقي ${d.daysLeft} يوم',
                    ),
                    trailing: TextButton(
                      onPressed: () {
                        setState(() {
                          d.state = isActive ? 'pending_traffic' : 'مفعل';
                          _saveCheckpoint();
                        });
                      },
                      child: Text(isActive ? 'مفعل' : 'تفعيل RPC'),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        if (_sosLogs.isNotEmpty) ...[
          const SizedBox(height: 10),
          Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'سجل طوارئ SOS العاجل',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ..._sosLogs.map((log) => Text('• $log')),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 10),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ورشة أبوعلي الرقمية — المهرة',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('الدعم الفني: 771266717'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

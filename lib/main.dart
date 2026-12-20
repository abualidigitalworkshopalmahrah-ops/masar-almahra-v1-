import 'package:flutter/material.dart';

const String kSupabaseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'https://glfwfohpuylpihycliwt.supabase.co',
);

const String kSupabaseAnonKey = String.fromEnvironment(
  'SUPABASE_ANON_KEY',
  defaultValue: '',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MasarAlmahraApp());
}

class MasarAlmahraApp extends StatelessWidget {
  const MasarAlmahraApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0F766E),
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسار المهرة',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
        cardTheme: CardTheme(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const MasarShellScreen(),
    );
  }
}

enum UserRole { passenger, driver }

class SoumRequest {
  SoumRequest({
    required this.id,
    required this.fromArea,
    required this.toArea,
    required this.currentBid,
    required this.status,
    required this.offersCount,
  });

  final String id;
  final String fromArea;
  final String toArea;
  int currentBid;
  String status;
  int offersCount;
}

class CommunityReport {
  CommunityReport({
    required this.category,
    required this.title,
    required this.location,
    required this.severity,
  });

  final String category;
  final String title;
  final String location;
  final String severity;
}

class MasarShellScreen extends StatefulWidget {
  const MasarShellScreen({super.key});

  @override
  State<MasarShellScreen> createState() => _MasarShellScreenState();
}

class _MasarShellScreenState extends State<MasarShellScreen> {
  int _selectedIndex = 0;
  UserRole _role = UserRole.passenger;

  final List<String> _intercityCities = const [
    'المكلا',
    'عدن',
    'صنعاء',
    'تعز',
    'مأرب',
    'لحج',
    'أبين',
  ];

  String _fromCity = 'المهرة';
  String _toCity = 'المكلا';
  int _seats = 1;
  String _bookingMessage = '';

  final List<SoumRequest> _soumRequests = [
    SoumRequest(
      id: 'SM-101',
      fromArea: 'الغيضة - السوق المركزي',
      toArea: 'ميناء نشطون',
      currentBid: 4500,
      status: 'مفتوح للسوم',
      offersCount: 3,
    ),
    SoumRequest(
      id: 'SM-102',
      fromArea: 'قشن',
      toArea: 'الغيضة - المستشفى',
      currentBid: 7000,
      status: 'بانتظار التأكيد',
      offersCount: 2,
    ),
  ];

  final List<CommunityReport> _reports = [
    CommunityReport(
      category: 'طوارئ الطرق',
      title: 'تجمع مياه سيول خفيف على المنعطف',
      location: 'طريق الغيضة - حصوين',
      severity: 'تنبيه',
    ),
    CommunityReport(
      category: 'مفقودات',
      title: 'حقيبة سفر صغيرة قرب محطة الانطلاق',
      location: 'الغيضة',
      severity: 'متابعة',
    ),
    CommunityReport(
      category: 'خدمات',
      title: 'مطعم ومخبز الساحل — متاح حتى منتصف الليل',
      location: 'شارع المطار، الغيضة',
      severity: 'نشط',
    ),
  ];

  final List> _driverCodes = [
    {
      'driver': 'سالم بن مبارك',
      'code': 'MHR-8492',
      'traffic': 'مطابق لبيانات المرور',
      'state': 'مفعل',
    },
    {
      'driver': 'عوض سعيد',
      'code': 'MHR-3105',
      'traffic': 'بانتظار مراجعة الضمان',
      'state': 'معلق',
    },
  ];

  void _openNewSoumDialog() {
    final fromController = TextEditingController(text: 'الغيضة');
    final toController = TextEditingController(text: 'سيحوت');
    final bidController = TextEditingController(text: '5000');

    showDialog<void>(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('إضافة طلب سوم جديد'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: fromController,
                  decoration: const InputDecoration(labelText: 'نقطة الانطلاق'),
                ),
                TextField(
                  controller: toController,
                  decoration: const InputDecoration(labelText: 'الوجهة'),
                ),
                TextField(
                  controller: bidController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'السوم المقترح (ر.ي)',
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              FilledButton(
                onPressed: () {
                  final parsedBid = int.tryParse(bidController.text.trim()) ?? 4000;
                  setState(() {
                    _soumRequests.insert(
                      0,
                      SoumRequest(
                        id: 'SM-${103 + _soumRequests.length}',
                        fromArea: fromController.text.trim().isEmpty
                            ? 'الغيضة'
                            : fromController.text.trim(),
                        toArea: toController.text.trim().isEmpty
                            ? 'سيحوت'
                            : toController.text.trim(),
                        currentBid: parsedBid,
                        status: 'مفتوح للسوم',
                        offersCount: 1,
                      ),
                    );
                  });
                  Navigator.pop(context);
                },
                child: const Text('نشر السوم'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openNewReportDialog() {
    String selectedCategory = 'طوارئ الطرق';
    final titleController = TextEditingController();
    final locationController = TextEditingController(text: 'المهرة');

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: AlertDialog(
                title: const Text('إضافة بلاغ أو خدمة'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedCategory,
                      items: const [
                        DropdownMenuItem(
                          value: 'طوارئ الطرق',
                          child: Text('طوارئ الطرق'),
                        ),
                        DropdownMenuItem(
                          value: 'مفقودات',
                          child: Text('مفقودات'),
                        ),
                        DropdownMenuItem(
                          value: 'خدمات',
                          child: Text('خدمات (مطاعم/بقالات)'),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setModalState(() => selectedCategory = val);
                        }
                      },
                      decoration: const InputDecoration(labelText: 'التصنيف'),
                    ),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'تفاصيل مختصرة'),
                    ),
                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(labelText: 'الموقع'),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        _reports.insert(
                          0,
                          CommunityReport(
                            category: selectedCategory,
                            title: titleController.text.trim().isEmpty
                                ? 'بلاغ جديد من المستخدم'
                                : titleController.text.trim(),
                            location: locationController.text.trim().isEmpty
                                ? 'المهرة'
                                : locationController.text.trim(),
                            severity: selectedCategory == 'طوارئ الطرق'
                                ? 'تنبيه'
                                : 'نشط',
                          ),
                        );
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('إرسال'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildSoumTab(),
      _buildIntercityTab(),
      _buildCommunityTab(),
      _buildAccountAdminTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'مسار المهرة',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'طريقك آمن وسومك أوضح',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SegmentedButton<UserRole>(
              segments: const [
                ButtonSegment(value: UserRole.passenger, label: Text('راكب')),
                ButtonSegment(value: UserRole.driver, label: Text('سائق')),
              ],
              selected: {_role},
              onSelectionChanged: (selection) {
                setState(() => _role = selection.first);
              },
            ),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _openNewSoumDialog,
              icon: const Icon(Icons.add),
              label: const Text('سوم جديد'),
            )
          : _selectedIndex == 2
              ? FloatingActionButton.extended(
                  onPressed: _openNewReportDialog,
                  icon: const Icon(Icons.campaign_outlined),
                  label: const Text('بلاغ جديد'),
                )
              : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.local_taxi_outlined),
            selectedIcon: Icon(Icons.local_taxi),
            label: 'السوم',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_bus_outlined),
            selectedIcon: Icon(Icons.directions_bus),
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
        _StatusBanner(
          title: _role == UserRole.passenger
              ? 'وضع الراكب نشط — اطرح سومتك واختر العرض الأنسب'
              : 'وضع السائق نشط — قدّم عرضك على الطلبات المتاحة',
          subtitle: 'التتبع المباشر والربط اللحظي بقاعدة البيانات جاهز للربط التالي',
        ),
        const SizedBox(height: 12),
        ..._soumRequests.map((req) {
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
                        '${req.id} • ${req.status}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${req.currentBid} ر.ي',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('من: ${req.fromArea}'),
                  Text('إلى: ${req.toArea}'),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('العروض: ${req.offersCount}'),
                      Row(
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              setState(() {
                                req.currentBid += 500;
                                req.offersCount += 1;
                              });
                            },
                            child: const Text('+500 سوم'),
                          ),
                          const SizedBox(width: 8),
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                req.status = _role == UserRole.driver
                                    ? 'تم إرسال عرض السائق'
                                    : 'تم اعتماد السوم';
                              });
                            },
                            child: Text(
                              _role == UserRole.driver ? 'تقديم عرض' : 'اعتماد',
                            ),
                          ),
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

  Widget _buildIntercityTab() {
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
                  'حجز السفريات بين المدن',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _fromCity,
                  decoration: const InputDecoration(labelText: 'مدينة الانطلاق'),
                  items: ['المهرة', ..._intercityCities]
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _fromCity = val);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _toCity,
                  decoration: const InputDecoration(labelText: 'مدينة الوصول'),
                  items: _intercityCities
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _toCity = val);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('عدد المقاعد:'),
                    IconButton(
                      onPressed: () {
                        if (_seats > 1) setState(() => _seats--);
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$_seats'),
                    IconButton(
                      onPressed: () {
                        if (_seats < 8) setState(() => _seats++);
                      },
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        _bookingMessage =
                            'تم تسجيل طلب حجز ($_seats مقعد) من $_fromCity إلى $_toCity.';
                      });
                    },
                    child: const Text('تأكيد طلب الحجز'),
                  ),
                ),
                if (_bookingMessage.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    _bookingMessage,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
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

  Widget _buildCommunityTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: _reports.map((report) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(
              report.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${report.category} • ${report.location}'),
            trailing: Chip(label: Text(report.severity)),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAccountAdminTab() {
    final hasAnonKey = kSupabaseAnonKey.isNotEmpty;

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
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text('Supabase URL: $kSupabaseUrl'),
                Text('Anon Key configured: ${hasAnonKey ? 'Yes' : 'No'}'),
                const Text('تسجيل الدخول: بدون بريد إلكتروني (رقم الجوال/الهوية)'),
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
                const Text(
                  'بوابة أكواد التفعيل والتحقق المروري',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                ..._driverCodes.map((item) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('${item['driver']} (${item['code']})'),
                    subtitle: Text('${item['traffic']}'),
                    trailing: TextButton(
                      onPressed: () {
                        setState(() {
                          item['state'] =
                              item['state'] == 'مفعل' ? 'معلق' : 'مفعل';
                        });
                      },
                      child: Text(item['state'] ?? ''),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Card(
          child: ListTile(
            title: Text('ورشة أبوعلي الرقمية — المهرة'),
            subtitle: Text('الدعم الفني: 771266717'),
          ),
        ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

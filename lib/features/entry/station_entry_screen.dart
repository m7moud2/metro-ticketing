import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/location/location_service.dart';
import 'package:metro_ticketing/features/nfc/nfc_screen.dart'; // استيراد شاشة NFC
import 'package:metro_ticketing/features/scan/presentation/pages/qr_scan_screen.dart';

class StationEntryScreen extends StatefulWidget {
  const StationEntryScreen({super.key});

  @override
  State<StationEntryScreen> createState() => _StationEntryScreenState();
}

class _StationEntryScreenState extends State<StationEntryScreen> {
  String _currentStation = 'جارٍ التحديد...';
  bool _isLoading = true;
  final List<Map<String, dynamic>> _nearbyStations = [];

  @override
  void initState() {
    super.initState();
    _loadStationInfo();
  }

  Future<void> _loadStationInfo() async {
    setState(() => _isLoading = true);

    try {
      // الحصول على المحطة الحالية
      final station = await LocationService.getNearestMetroStation();

      // محاكاة استرجاع المحطات القريبة من الخادم
      await Future.delayed(const Duration(milliseconds: 800));

      setState(() {
        _currentStation = station;
        _nearbyStations.addAll([
          {
            'name': station,
            'distance': '0 متر',
            'isActive': true,
            'lastEntryTime':
                DateTime.now().subtract(const Duration(minutes: 15)),
          },
          {
            'name': 'محطة السادات',
            'distance': '850 متر',
            'isActive': true,
            'lastEntryTime': DateTime.now().subtract(const Duration(hours: 2)),
          },
          {
            'name': 'محطة جمال عبد الناصر',
            'distance': '1.2 كم',
            'isActive': true,
            'lastEntryTime': DateTime.now().subtract(const Duration(days: 1)),
          },
          {
            'name': 'محطة العتبة',
            'distance': '1.8 كم',
            'isActive': false, // محطة مغلقة للصيانة
            'lastEntryTime': DateTime.now().subtract(const Duration(days: 5)),
          },
        ]);
      });
    } catch (e) {
      setState(() => _currentStation = "خطأ في التحديد");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الدخول بالمحطة'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCurrentStationCard(),
                  const SizedBox(height: 24),
                  const Text(
                    'اختر طريقة الدخول',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildEntryMethodCards(),
                  const SizedBox(height: 24),
                  const Text(
                    'المحطات القريبة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildNearbyStationsList(),
                  const SizedBox(height: 24),
                  _buildInfoCard(),
                ],
              ),
            ),
    );
  }

  Widget _buildCurrentStationCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: 32,
                  color: AppColors.primary,
                ),
                SizedBox(width: 12),
                Text(
                  'المحطة الحالية',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _currentStation,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _currentStation.startsWith('خطأ')
                    ? AppColors.error
                    : AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'آخر تحديث: ${TimeOfDay.now().format(context)}',
              style: TextStyle(
                color: AppColors.textDark.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEntryMethodCards() {
    return Row(
      children: [
        Expanded(
          child: _buildEntryMethodCard(
            'NFC',
            Icons.nfc,
            AppColors.primary,
            'استخدم خاصية NFC للدخول بشكل سريع',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NfcScreen()),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildEntryMethodCard(
            'QR كود',
            Icons.qr_code_scanner,
            AppColors.secondary,
            'مسح رمز QR على بوابة المحطة',
            () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const QrScanScreen(
                    title: 'مسح رمز المحطة',
                    description: 'قم بمسح رمز QR الموجود على بوابة الدخول',
                  ),
                ),
              );

              if (result != null && context.mounted) {
                // محاكاة معالجة الدخول
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('تم مسح الرمز: $result - جاري فتح البوابة...'),
                    backgroundColor: AppColors.success,
                  ),
                );
                
                // هنا يمكن إضافة منطق الاتصال بالخادم لتسجيل الدخول
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEntryMethodCard(
    String title,
    IconData icon,
    Color color,
    String description,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNearbyStationsList() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _nearbyStations.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final station = _nearbyStations[index];
            return ListTile(
              leading: Icon(
                Icons.train,
                color: station['isActive']
                    ? AppColors.primary
                    : Colors.grey.shade400,
              ),
              title: Text(
                station['name'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: station['isActive']
                      ? AppColors.textDark
                      : Colors.grey.shade600,
                ),
              ),
              subtitle: Row(
                children: [
                  Text('المسافة: ${station['distance']}'),
                  const SizedBox(width: 8),
                  if (station['lastEntryTime'] != null)
                    Text(
                      'آخر دخول: ${TimeAgo.format(station['lastEntryTime'] as DateTime)}',
                      style:
                          TextStyle(color: Colors.grey.shade500, fontSize: 12),
                    ),
                  if (!station['isActive'])
                    const Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Text(
                        '(مغلقة)',
                        style: TextStyle(
                            color: AppColors.error,
                            fontWeight: FontWeight.bold,
                            fontSize: 12),
                      ),
                    ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: station['isActive']
                  ? () {
                      // يمكنك هنا إضافة منطق للانتقال أو تحديد هذه المحطة
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تم اختيار محطة ${station['name']}'),
                        ),
                      );
                    }
                  : null, // تعطيل الضغط على المحطات المغلقة
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'معلومات هامة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '• يتم تحديث قائمة المحطات القريبة تلقائيًا.',
              style: TextStyle(fontSize: 14, color: AppColors.textMedium),
            ),
            SizedBox(height: 4),
            Text(
              '• المحطات المغلقة للصيانة ستظهر باللون الرمادي ولا يمكن اختيارها.',
              style: TextStyle(fontSize: 14, color: AppColors.textMedium),
            ),
          ],
        ),
      ),
    );
  }
}

class TimeAgo {
  static String format(DateTime date) {
    final Duration diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds} ثواني مضت';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes} دقائق مضت';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} ساعات مضت';
    } else {
      return '${diff.inDays} أيام مضت';
    }
  }
}

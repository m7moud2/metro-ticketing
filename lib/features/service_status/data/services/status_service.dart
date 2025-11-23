
import 'package:metro_ticketing/features/service_status/data/models/line_status_model.dart';
import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';

class StatusService {
  // Simulating an API call to get live status
  static Future<List<LineStatus>> getNetworkStatus() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock Data based on Cairo Transport Data
    return [
      LineStatus(
        lineId: 'm1',
        lineName: 'الخط الأول (المرج - حلوان)',
        type: TransportType.metro,
        status: ServiceState.normal,
        lastUpdated: DateTime.now(),
      ),
      LineStatus(
        lineId: 'm2',
        lineName: 'الخط الثاني (شبرا - المنيب)',
        type: TransportType.metro,
        status: ServiceState.crowded,
        message: 'ازدحام في محطة الشهداء',
        lastUpdated: DateTime.now(),
      ),
      LineStatus(
        lineId: 'm3',
        lineName: 'الخط الثالث (الأخضر)',
        type: TransportType.metro,
        status: ServiceState.normal,
        lastUpdated: DateTime.now(),
      ),
      LineStatus(
        lineId: 'monorail_east',
        lineName: 'مونوريل العاصمة',
        type: TransportType.monorail,
        status: ServiceState.maintenance,
        message: 'التشغيل التجريبي',
        lastUpdated: DateTime.now(),
      ),
      LineStatus(
        lineId: 'brt_1',
        lineName: 'الأتوبيس الترددي',
        type: TransportType.brt,
        status: ServiceState.normal,
        lastUpdated: DateTime.now(),
      ),
    ];
  }
}

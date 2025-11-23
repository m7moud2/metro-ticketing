import 'package:flutter/material.dart';
import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';

enum ServiceState {
  normal,   // يعمل بانتظام
  crowded,  // مزدحم
  delayed,  // يوجد تأخير
  stopped,  // متوقف
  maintenance // صيانة
}

class LineStatus {
  final String lineId;
  final String lineName;
  final TransportType type;
  final ServiceState status;
  final String? message; // تفاصيل إضافية، مثلاً "تأخير 10 دقائق بسبب عطل فني"
  final DateTime lastUpdated;

  const LineStatus({
    required this.lineId,
    required this.lineName,
    required this.type,
    required this.status,
    this.message,
    required this.lastUpdated,
  });

  Color get statusColor {
    switch (status) {
      case ServiceState.normal:
        return Colors.green;
      case ServiceState.crowded:
        return Colors.orange;
      case ServiceState.delayed:
        return Colors.amber;
      case ServiceState.stopped:
        return Colors.red;
      case ServiceState.maintenance:
        return Colors.blueGrey;
    }
  }

  String get statusText {
    switch (status) {
      case ServiceState.normal:
        return 'يعمل بانتظام';
      case ServiceState.crowded:
        return 'مزدحم';
      case ServiceState.delayed:
        return 'يوجد تأخير';
      case ServiceState.stopped:
        return 'متوقف';
      case ServiceState.maintenance:
        return 'صيانة دورية';
    }
  }
}

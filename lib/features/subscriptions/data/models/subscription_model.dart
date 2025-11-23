import 'package:flutter/material.dart';

enum SubscriptionType {
  public,       // جمهور
  student,      // طالب
  senior,       // كبار السن (تم تغيير elderly إلى senior)
  disability,   // ذوي الهمم (تم تغيير specialNeeds إلى disability)
  monthly,      // شهري عادي
  yearly,       // سنوي عادي
}

enum SubscriptionDuration {
  monthly,    // شهري
  quarterly,  // ربع سنوي (3 شهور)
  annual      // سنوي
}

class SubscriptionPlan {
  final String id;
  final String nameAr;
  final String descriptionAr;
  final SubscriptionType type;
  final double price;
  final int durationDays;
  final List<String> features;

  const SubscriptionPlan({
    required this.id,
    required this.nameAr,
    required this.descriptionAr,
    required this.type,
    required this.price,
    required this.durationDays,
    required this.features,
  });

  String get durationText {
    if (durationDays >= 365) {
      return 'سنة كاملة';
    } else if (durationDays >= 90) {
      return '3 شهور';
    } else if (durationDays >= 30) {
      return 'شهر واحد';
    } else {
      return '$durationDays يوم';
    }
  }

  Color get color {
    switch (type) {
      case SubscriptionType.public:
        return Colors.blue;
      case SubscriptionType.student:
        return Colors.green;
      case SubscriptionType.senior:
        return Colors.orange;
      case SubscriptionType.disability:
        return Colors.purple;
      case SubscriptionType.monthly:
        return Colors.blue;
      case SubscriptionType.yearly:
        return Colors.indigo;
    }
  }
}

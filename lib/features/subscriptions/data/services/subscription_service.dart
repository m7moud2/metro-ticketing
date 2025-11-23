import 'package:metro_ticketing/features/subscriptions/data/models/subscription_model.dart';

class SubscriptionService {
  static Future<List<SubscriptionPlan>> getAvailablePlans() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    return const [
      SubscriptionPlan(
        id: 'monthly_public',
        nameAr: 'اشتراك شهري',
        descriptionAr: 'اشتراك شهري للجمهور العام',
        type: SubscriptionType.monthly,
        price: 250.0,
        durationDays: 30,
        features: [
          'رحلات غير محدودة لمدة شهر',
          'صالح لجميع خطوط المترو',
          'توفير 40% من التكلفة',
          'تجديد تلقائي اختياري',
        ],
      ),
      SubscriptionPlan(
        id: 'yearly_public',
        nameAr: 'اشتراك سنوي',
        descriptionAr: 'اشتراك سنوي للجمهور العام',
        type: SubscriptionType.yearly,
        price: 2400.0,
        durationDays: 365,
        features: [
          'رحلات غير محدودة لمدة سنة',
          'صالح لجميع خطوط المترو',
          'توفير 60% من التكلفة',
          'أولوية في الدعم الفني',
        ],
      ),
      SubscriptionPlan(
        id: 'student_quarterly',
        nameAr: 'اشتراك الطلبة',
        descriptionAr: 'اشتراك ربع سنوي للطلاب',
        type: SubscriptionType.student,
        price: 50.0,
        durationDays: 90,
        features: [
          'رحلات غير محدودة لمدة 3 شهور',
          'مدعوم بالكامل للطلاب',
          'يتطلب بطاقة طالب سارية',
          'لجميع المراحل الدراسية',
        ],
      ),
      SubscriptionPlan(
        id: 'senior_quarterly',
        nameAr: 'اشتراك كبار السن',
        descriptionAr: 'اشتراك ربع سنوي لكبار السن',
        type: SubscriptionType.senior,
        price: 150.0,
        durationDays: 90,
        features: [
          'رحلات غير محدودة لمدة 3 شهور',
          'خصم 50% للمواطنين فوق 60 سنة',
          'يتطلب إثبات العمر',
          'أولوية في المقاعد',
        ],
      ),
      SubscriptionPlan(
        id: 'disability_quarterly',
        nameAr: 'اشتراك ذوي الهمم',
        descriptionAr: 'اشتراك ربع سنوي لذوي الهمم',
        type: SubscriptionType.disability,
        price: 30.0,
        durationDays: 90,
        features: [
          'رحلات غير محدودة لمدة 3 شهور',
          'تخفيض 90% من السعر الأصلي',
          'مرافق مجاني',
          'يتطلب بطاقة ذوي الهمم',
        ],
      ),
    ];
  }
}

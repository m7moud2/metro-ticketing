/// نظام الأرباح الشامل لتطبيق تذاكر المترو
/// 
/// هذا الملف يحتوي على جميع مصادر الدخل والعمولات
library;

import 'package:flutter/foundation.dart';

class RevenueModel {
  // 1. عمولة على كل تذكرة مباعة
  static const double ticketCommissionPercentage = 0.05; // 5%
  
  // 2. عمولة على شحن المحفظة
  static const double walletRechargeCommissionPercentage = 0.02; // 2%
  
  // 3. رسوم خدمة على التحويلات
  static const double transferServiceFee = 2.0; // 2 جنيه لكل تحويل
  
  // 4. عمولة على الاشتراكات
  static const double subscriptionCommissionPercentage = 0.10; // 10%
  
  // 5. إيرادات الإعلانات (شهرياً لكل مستخدم نشط)
  static const double monthlyAdRevenuePerUser = 5.0; // 5 جنيه/شهر
  
  // 6. رسوم الشراكات مع المطاعم والمحلات
  static const double partnerCommissionPercentage = 0.15; // 15%
  
  // 7. رسوم Premium (اشتراك شهري)
  static const double premiumMonthlyFee = 29.99; // 29.99 جنيه/شهر
  
  // 8. عمولة على خدمات إضافية (توصيل، حجز مواقف)
  static const double additionalServicesCommission = 0.20; // 20%

  /// حساب الربح من بيع تذكرة
  static double calculateTicketRevenue(double ticketPrice) {
    return ticketPrice * ticketCommissionPercentage;
  }

  /// حساب الربح من شحن المحفظة
  static double calculateWalletRechargeRevenue(double rechargeAmount) {
    return rechargeAmount * walletRechargeCommissionPercentage;
  }

  /// حساب الربح من تحويل الأموال
  static double calculateTransferRevenue() {
    return transferServiceFee;
  }

  /// حساب الربح من الاشتراكات
  static double calculateSubscriptionRevenue(double subscriptionPrice) {
    return subscriptionPrice * subscriptionCommissionPercentage;
  }

  /// حساب الربح الشهري من الإعلانات
  static double calculateMonthlyAdRevenue(int activeUsers) {
    return activeUsers * monthlyAdRevenuePerUser;
  }

  /// حساب الربح من الشراكات
  static double calculatePartnerRevenue(double purchaseAmount) {
    return purchaseAmount * partnerCommissionPercentage;
  }

  /// حساب الربح من Premium
  static double calculatePremiumRevenue(int premiumSubscribers) {
    return premiumSubscribers * premiumMonthlyFee;
  }

  /// حساب الربح من الخدمات الإضافية
  static double calculateAdditionalServicesRevenue(double servicePrice) {
    return servicePrice * additionalServicesCommission;
  }
}

/// سيناريو توقعات الأرباح
class RevenueProjection {
  final int dailyUsers;
  final int monthlyUsers;
  final int premiumUsers;

  const RevenueProjection({
    required this.dailyUsers,
    required this.monthlyUsers,
    required this.premiumUsers,
  });

  /// حساب الإيرادات اليومية المتوقعة
  Map<String, double> calculateDailyRevenue() {
    // افتراضات:
    // - 70% من المستخدمين يشترون تذكرة يومياً (متوسط 7 جنيه)
    // - 20% يشحنون المحفظة (متوسط 100 جنيه)
    // - 5% يقومون بتحويلات
    // - 10% يشترون من الشركاء (متوسط 50 جنيه)
    
    final ticketRevenue = dailyUsers * 0.7 * RevenueModel.calculateTicketRevenue(7.0);
    final walletRevenue = dailyUsers * 0.2 * RevenueModel.calculateWalletRechargeRevenue(100.0);
    final transferRevenue = dailyUsers * 0.05 * RevenueModel.calculateTransferRevenue();
    final partnerRevenue = dailyUsers * 0.1 * RevenueModel.calculatePartnerRevenue(50.0);
    
    return {
      'tickets': ticketRevenue,
      'wallet_recharge': walletRevenue,
      'transfers': transferRevenue,
      'partners': partnerRevenue,
      'total': ticketRevenue + walletRevenue + transferRevenue + partnerRevenue,
    };
  }

  /// حساب الإيرادات الشهرية المتوقعة
  Map<String, double> calculateMonthlyRevenue() {
    final daily = calculateDailyRevenue();
    final dailyTotal = daily['total']! * 30; // 30 يوم
    
    // إيرادات شهرية إضافية
    final adRevenue = RevenueModel.calculateMonthlyAdRevenue(monthlyUsers);
    final premiumRevenue = RevenueModel.calculatePremiumRevenue(premiumUsers);
    final subscriptionRevenue = monthlyUsers * 0.15 * RevenueModel.calculateSubscriptionRevenue(150.0);
    
    return {
      'daily_operations': dailyTotal,
      'advertisements': adRevenue,
      'premium_subscriptions': premiumRevenue,
      'monthly_subscriptions': subscriptionRevenue,
      'total': dailyTotal + adRevenue + premiumRevenue + subscriptionRevenue,
    };
  }

  /// حساب الإيرادات السنوية المتوقعة
  double calculateYearlyRevenue() {
    return calculateMonthlyRevenue()['total']! * 12;
  }
}

/// مثال على السيناريوهات المختلفة
class RevenueScenarios {
  /// سيناريو متحفظ (Conservative)
  static RevenueProjection conservative = const RevenueProjection(
    dailyUsers: 1000,      // 1,000 مستخدم يومي
    monthlyUsers: 5000,    // 5,000 مستخدم شهري
    premiumUsers: 100,     // 100 مشترك بريميوم
  );

  /// سيناريو متوسط (Moderate)
  static RevenueProjection moderate = const RevenueProjection(
    dailyUsers: 5000,      // 5,000 مستخدم يومي
    monthlyUsers: 25000,   // 25,000 مستخدم شهري
    premiumUsers: 500,     // 500 مشترك بريميوم
  );

  /// سيناريو متفائل (Optimistic)
  static RevenueProjection optimistic = const RevenueProjection(
    dailyUsers: 20000,     // 20,000 مستخدم يومي
    monthlyUsers: 100000,  // 100,000 مستخدم شهري
    premiumUsers: 2000,    // 2,000 مشترك بريميوم
  );

  /// طباعة تقرير الأرباح لجميع السيناريوهات
  static void printRevenueReport() {
    debugPrint('═══════════════════════════════════════════════════════════');
    debugPrint('           تقرير توقعات الأرباح - تطبيق تذاكر المترو');
    debugPrint('═══════════════════════════════════════════════════════════\n');

    _printScenario('السيناريو المتحفظ', conservative);
    _printScenario('السيناريو المتوسط', moderate);
    _printScenario('السيناريو المتفائل', optimistic);
  }

  static void _printScenario(String name, RevenueProjection projection) {
    final daily = projection.calculateDailyRevenue();
    final monthly = projection.calculateMonthlyRevenue();
    final yearly = projection.calculateYearlyRevenue();

    debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    debugPrint(name);
    debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    debugPrint('المستخدمون اليوميون: ${projection.dailyUsers}');
    debugPrint('المستخدمون الشهريون: ${projection.monthlyUsers}');
    debugPrint('المشتركون بريميوم: ${projection.premiumUsers}');
    debugPrint('');
    debugPrint('الإيرادات اليومية:');
    debugPrint('  - التذاكر: ${daily['tickets']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - شحن المحفظة: ${daily['wallet_recharge']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - التحويلات: ${daily['transfers']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - الشراكات: ${daily['partners']!.toStringAsFixed(2)} جنيه');
    debugPrint('  ─────────────────────────────────────');
    debugPrint('  الإجمالي اليومي: ${daily['total']!.toStringAsFixed(2)} جنيه');
    debugPrint('');
    debugPrint('الإيرادات الشهرية:');
    debugPrint('  - العمليات اليومية: ${monthly['daily_operations']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - الإعلانات: ${monthly['advertisements']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - اشتراكات بريميوم: ${monthly['premium_subscriptions']!.toStringAsFixed(2)} جنيه');
    debugPrint('  - الاشتراكات الشهرية: ${monthly['monthly_subscriptions']!.toStringAsFixed(2)} جنيه');
    debugPrint('  ─────────────────────────────────────');
    debugPrint('  الإجمالي الشهري: ${monthly['total']!.toStringAsFixed(2)} جنيه');
    debugPrint('');
    debugPrint('الإيرادات السنوية المتوقعة: ${yearly.toStringAsFixed(2)} جنيه');
    debugPrint('');
  }
}

/// مصادر الدخل الإضافية
class AdditionalRevenueStreams {
  // 1. رعاية الشركات للمحطات
  static const double stationSponsorshipMonthly = 5000.0; // 5,000 جنيه/شهر لكل محطة

  // 2. الإعلانات داخل التطبيق
  static const double bannerAdCPM = 2.0; // 2 جنيه لكل 1000 ظهور
  static const double videoAdCPV = 0.5; // 0.5 جنيه لكل مشاهدة

  // 3. بيع البيانات المجمعة (مجهولة الهوية)
  static const double dataAnalyticsMonthly = 10000.0; // 10,000 جنيه/شهر

  // 4. رسوم API للمطورين
  static const double apiAccessMonthly = 500.0; // 500 جنيه/شهر لكل مطور

  // 5. خدمات B2B للشركات
  static const double corporatePackageMonthly = 2000.0; // 2,000 جنيه/شهر لكل شركة
}

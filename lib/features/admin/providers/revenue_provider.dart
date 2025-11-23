import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:metro_ticketing/core/models/revenue_model.dart';
import 'dart:convert';

class RevenueProvider with ChangeNotifier {
  // إحصائيات الأرباح
  double _totalRevenue = 0.0;
  double _todayRevenue = 0.0;
  double _monthRevenue = 0.0;
  
  // تفاصيل الأرباح حسب المصدر
  double _ticketRevenue = 0.0;
  double _walletRechargeRevenue = 0.0;
  double _transferRevenue = 0.0;
  double _subscriptionRevenue = 0.0;
  double _partnerRevenue = 0.0;
  double _premiumRevenue = 0.0;
  
  // إحصائيات المستخدمين
  int _totalUsers = 0;
  int _activeUsersToday = 0;
  int _premiumUsers = 0;
  
  // سجل المعاملات
  List<RevenueTransaction> _transactions = [];

  // Getters
  double get totalRevenue => _totalRevenue;
  double get todayRevenue => _todayRevenue;
  double get monthRevenue => _monthRevenue;
  double get ticketRevenue => _ticketRevenue;
  double get walletRechargeRevenue => _walletRechargeRevenue;
  double get transferRevenue => _transferRevenue;
  double get subscriptionRevenue => _subscriptionRevenue;
  double get partnerRevenue => _partnerRevenue;
  double get premiumRevenue => _premiumRevenue;
  int get totalUsers => _totalUsers;
  int get activeUsersToday => _activeUsersToday;
  int get premiumUsers => _premiumUsers;
  List<RevenueTransaction> get transactions => _transactions;

  RevenueProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _totalRevenue = prefs.getDouble('total_revenue') ?? 0.0;
      _todayRevenue = prefs.getDouble('today_revenue') ?? 0.0;
      _monthRevenue = prefs.getDouble('month_revenue') ?? 0.0;
      _ticketRevenue = prefs.getDouble('ticket_revenue') ?? 0.0;
      _walletRechargeRevenue = prefs.getDouble('wallet_recharge_revenue') ?? 0.0;
      _transferRevenue = prefs.getDouble('transfer_revenue') ?? 0.0;
      _subscriptionRevenue = prefs.getDouble('subscription_revenue') ?? 0.0;
      _partnerRevenue = prefs.getDouble('partner_revenue') ?? 0.0;
      _premiumRevenue = prefs.getDouble('premium_revenue') ?? 0.0;
      _totalUsers = prefs.getInt('total_users') ?? 0;
      _activeUsersToday = prefs.getInt('active_users_today') ?? 0;
      _premiumUsers = prefs.getInt('premium_users') ?? 0;
      
      final transactionsJson = prefs.getString('revenue_transactions');
      if (transactionsJson != null) {
        final List<dynamic> decoded = json.decode(transactionsJson);
        _transactions = decoded.map((e) => RevenueTransaction.fromJson(e)).toList();
      }
      
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading revenue data: $e');
    }
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('total_revenue', _totalRevenue);
      await prefs.setDouble('today_revenue', _todayRevenue);
      await prefs.setDouble('month_revenue', _monthRevenue);
      await prefs.setDouble('ticket_revenue', _ticketRevenue);
      await prefs.setDouble('wallet_recharge_revenue', _walletRechargeRevenue);
      await prefs.setDouble('transfer_revenue', _transferRevenue);
      await prefs.setDouble('subscription_revenue', _subscriptionRevenue);
      await prefs.setDouble('partner_revenue', _partnerRevenue);
      await prefs.setDouble('premium_revenue', _premiumRevenue);
      await prefs.setInt('total_users', _totalUsers);
      await prefs.setInt('active_users_today', _activeUsersToday);
      await prefs.setInt('premium_users', _premiumUsers);
      
      final transactionsJson = json.encode(
        _transactions.map((e) => e.toJson()).toList(),
      );
      await prefs.setString('revenue_transactions', transactionsJson);
    } catch (e) {
      debugPrint('Error saving revenue data: $e');
    }
  }

  /// تسجيل ربح من بيع تذكرة
  Future<void> recordTicketSale(double ticketPrice) async {
    final revenue = RevenueModel.calculateTicketRevenue(ticketPrice);
    await _addRevenue(revenue, RevenueSource.ticket, 'بيع تذكرة');
    _ticketRevenue += revenue;
    await _saveData();
    notifyListeners();
  }

  /// تسجيل ربح من شحن المحفظة
  Future<void> recordWalletRecharge(double amount) async {
    final revenue = RevenueModel.calculateWalletRechargeRevenue(amount);
    await _addRevenue(revenue, RevenueSource.walletRecharge, 'شحن محفظة');
    _walletRechargeRevenue += revenue;
    await _saveData();
    notifyListeners();
  }

  /// تسجيل ربح من تحويل
  Future<void> recordTransfer() async {
    final revenue = RevenueModel.calculateTransferRevenue();
    await _addRevenue(revenue, RevenueSource.transfer, 'تحويل أموال');
    _transferRevenue += revenue;
    await _saveData();
    notifyListeners();
  }

  /// تسجيل ربح من اشتراك
  Future<void> recordSubscription(double subscriptionPrice) async {
    final revenue = RevenueModel.calculateSubscriptionRevenue(subscriptionPrice);
    await _addRevenue(revenue, RevenueSource.subscription, 'اشتراك شهري');
    _subscriptionRevenue += revenue;
    await _saveData();
    notifyListeners();
  }

  /// تسجيل ربح من شراكة
  Future<void> recordPartnerPurchase(double purchaseAmount) async {
    final revenue = RevenueModel.calculatePartnerRevenue(purchaseAmount);
    await _addRevenue(revenue, RevenueSource.partner, 'شراء من شريك');
    _partnerRevenue += revenue;
    await _saveData();
    notifyListeners();
  }

  /// تسجيل اشتراك بريميوم
  Future<void> recordPremiumSubscription() async {
    const revenue = RevenueModel.premiumMonthlyFee;
    await _addRevenue(revenue, RevenueSource.premium, 'اشتراك بريميوم');
    _premiumRevenue += revenue;
    _premiumUsers++;
    await _saveData();
    notifyListeners();
  }

  Future<void> _addRevenue(double amount, RevenueSource source, String description) async {
    _totalRevenue += amount;
    _todayRevenue += amount;
    _monthRevenue += amount;
    
    _transactions.insert(
      0,
      RevenueTransaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        amount: amount,
        source: source,
        description: description,
        date: DateTime.now(),
      ),
    );
    
    // الاحتفاظ بآخر 100 معاملة فقط
    if (_transactions.length > 100) {
      _transactions = _transactions.sublist(0, 100);
    }
  }

  /// إضافة مستخدم جديد
  Future<void> addUser() async {
    _totalUsers++;
    _activeUsersToday++;
    await _saveData();
    notifyListeners();
  }

  /// إعادة تعيين إحصائيات اليوم (يتم استدعاؤها يومياً)
  Future<void> resetDailyStats() async {
    _todayRevenue = 0.0;
    _activeUsersToday = 0;
    await _saveData();
    notifyListeners();
  }

  /// إعادة تعيين إحصائيات الشهر (يتم استدعاؤها شهرياً)
  Future<void> resetMonthlyStats() async {
    _monthRevenue = 0.0;
    await _saveData();
    notifyListeners();
  }

  /// الحصول على توقعات الأرباح
  Map<String, double> getProjections() {
    final projection = RevenueProjection(
      dailyUsers: _activeUsersToday > 0 ? _activeUsersToday : 100,
      monthlyUsers: _totalUsers,
      premiumUsers: _premiumUsers,
    );
    
    return projection.calculateMonthlyRevenue();
  }

  /// الحصول على أرباح آخر 7 أيام
  Map<String, double> getWeeklyRevenue() {
    final Map<String, double> weeklyData = {};
    final now = DateTime.now();
    
    // تهيئة الأيام السبعة الماضية بقيمة 0
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      // استخدام اسم اليوم بالعربية (يمكن تحسينه باستخدام intl)
      final dayName = _getDayName(date.weekday);
      weeklyData[dayName] = 0.0;
    }

    // تجميع الأرباح من المعاملات
    for (var transaction in _transactions) {
      final difference = now.difference(transaction.date).inDays;
      if (difference <= 6) {
        final dayName = _getDayName(transaction.date.weekday);
        if (weeklyData.containsKey(dayName)) {
          weeklyData[dayName] = (weeklyData[dayName] ?? 0) + transaction.amount;
        }
      }
    }
    
    return weeklyData;
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case DateTime.saturday: return 'السبت';
      case DateTime.sunday: return 'الأحد';
      case DateTime.monday: return 'الاثنين';
      case DateTime.tuesday: return 'الثلاثاء';
      case DateTime.wednesday: return 'الأربعاء';
      case DateTime.thursday: return 'الخميس';
      case DateTime.friday: return 'الجمعة';
      default: return '';
    }
  }
}

enum RevenueSource {
  ticket,
  walletRecharge,
  transfer,
  subscription,
  partner,
  premium,
  advertisement,
  other,
}

class RevenueTransaction {
  final String id;
  final double amount;
  final RevenueSource source;
  final String description;
  final DateTime date;

  RevenueTransaction({
    required this.id,
    required this.amount,
    required this.source,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'source': source.index,
      'description': description,
      'date': date.toIso8601String(),
    };
  }

  factory RevenueTransaction.fromJson(Map<String, dynamic> json) {
    return RevenueTransaction(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      source: RevenueSource.values[json['source'] as int],
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }

  String get sourceLabel {
    switch (source) {
      case RevenueSource.ticket:
        return 'تذاكر';
      case RevenueSource.walletRecharge:
        return 'شحن محفظة';
      case RevenueSource.transfer:
        return 'تحويلات';
      case RevenueSource.subscription:
        return 'اشتراكات';
      case RevenueSource.partner:
        return 'شراكات';
      case RevenueSource.premium:
        return 'بريميوم';
      case RevenueSource.advertisement:
        return 'إعلانات';
      case RevenueSource.other:
        return 'أخرى';
    }
  }

  IconData get icon {
    switch (source) {
      case RevenueSource.ticket:
        return Icons.confirmation_number;
      case RevenueSource.walletRecharge:
        return Icons.account_balance_wallet;
      case RevenueSource.transfer:
        return Icons.send;
      case RevenueSource.subscription:
        return Icons.card_membership;
      case RevenueSource.partner:
        return Icons.handshake;
      case RevenueSource.premium:
        return Icons.workspace_premium;
      case RevenueSource.advertisement:
        return Icons.ads_click;
      case RevenueSource.other:
        return Icons.attach_money;
    }
  }

  Color get color {
    switch (source) {
      case RevenueSource.ticket:
        return Colors.blue;
      case RevenueSource.walletRecharge:
        return Colors.green;
      case RevenueSource.transfer:
        return Colors.orange;
      case RevenueSource.subscription:
        return Colors.purple;
      case RevenueSource.partner:
        return Colors.teal;
      case RevenueSource.premium:
        return Colors.amber;
      case RevenueSource.advertisement:
        return Colors.red;
      case RevenueSource.other:
        return Colors.grey;
    }
  }
}

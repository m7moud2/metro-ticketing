# 🎯 دليل نظام الأرباح - للمطور

## كيفية الوصول إلى لوحة الأرباح

### من الكود
```dart
// الطريقة الأولى: باستخدام Named Route
Navigator.pushNamed(context, AppRouter.revenueDashboard);

// الطريقة الثانية: مباشرة
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const RevenueDashboardScreen(),
  ),
);
```

### إضافة زر في الواجهة
يمكنك إضافة زر في أي مكان (مثلاً في صفحة البروفايل للأدمن):

```dart
ElevatedButton.icon(
  onPressed: () => Navigator.pushNamed(context, AppRouter.revenueDashboard),
  icon: const Icon(Icons.analytics),
  label: const Text('لوحة الأرباح'),
)
```

---

## كيفية تسجيل الأرباح تلقائياً

### 1. عند بيع تذكرة
```dart
// في BuyTicketScreen بعد الشراء الناجح
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordTicketSale(ticketPrice);
```

### 2. عند شحن المحفظة
```dart
// في WalletProvider - addBalance method
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordWalletRecharge(amount);
```

### 3. عند التحويل
```dart
// في WalletProvider - transferBalance method
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordTransfer();
```

### 4. عند الاشتراك
```dart
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordSubscription(subscriptionPrice);
```

### 5. عند الشراء من شريك
```dart
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordPartnerPurchase(purchaseAmount);
```

### 6. عند اشتراك Premium
```dart
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.recordPremiumSubscription();
```

---

## مثال تطبيقي كامل

### تحديث BuyTicketScreen لتسجيل الأرباح

```dart
void _buyTicket() async {
  final walletProvider = context.read<WalletProvider>();
  final revenueProvider = context.read<RevenueProvider>();
  final totalPrice = _ticketPrice * _ticketCount;

  setState(() => _isProcessing = true);

  try {
    // خصم من المحفظة
    await walletProvider.deductBalance(totalPrice, 'شراء تذاكر');
    
    // تسجيل الربح 🎯
    await revenueProvider.recordTicketSale(_ticketPrice);
    
    // إضافة مستخدم نشط
    await revenueProvider.addUser();
    
    // باقي الكود...
  } catch (e) {
    // معالجة الأخطاء
  }
}
```

### تحديث WalletProvider

```dart
import 'package:metro_ticketing/features/admin/providers/revenue_provider.dart';

class WalletProvider with ChangeNotifier {
  // ... الكود الموجود
  
  Future<void> addBalance(
    double amount, 
    String description,
    BuildContext context, // أضف context
  ) async {
    _currentBalance += amount;
    // ... الكود الموجود
    
    // تسجيل الربح 🎯
    final revenueProvider = context.read<RevenueProvider>();
    await revenueProvider.recordWalletRecharge(amount);
    
    await _saveData();
    notifyListeners();
  }
}
```

---

## عرض الإحصائيات في الواجهة

### في أي صفحة
```dart
Consumer<RevenueProvider>(
  builder: (context, revenueProvider, child) {
    return Column(
      children: [
        Text('إجمالي الأرباح: ${revenueProvider.totalRevenue} ج.م'),
        Text('أرباح اليوم: ${revenueProvider.todayRevenue} ج.م'),
        Text('عدد المستخدمين: ${revenueProvider.totalUsers}'),
      ],
    );
  },
)
```

---

## الحصول على التوقعات

```dart
final revenueProvider = context.read<RevenueProvider>();
final projections = revenueProvider.getProjections();

print('الأرباح المتوقعة هذا الشهر: ${projections['total']} ج.م');
print('من العمليات اليومية: ${projections['daily_operations']} ج.م');
print('من الإعلانات: ${projections['advertisements']} ج.م');
```

---

## طباعة تقرير الأرباح

```dart
import 'package:metro_ticketing/core/models/revenue_model.dart';

// في أي مكان في الكود
RevenueScenarios.printRevenueReport();

// سيطبع تقرير مفصل لجميع السيناريوهات
```

---

## إعادة تعيين الإحصائيات

### يومياً (في منتصف الليل)
```dart
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.resetDailyStats();
```

### شهرياً (أول كل شهر)
```dart
final revenueProvider = context.read<RevenueProvider>();
await revenueProvider.resetMonthlyStats();
```

---

## الوصول إلى البيانات

### الأرباح الإجمالية
```dart
final totalRevenue = revenueProvider.totalRevenue;
```

### أرباح اليوم
```dart
final todayRevenue = revenueProvider.todayRevenue;
```

### أرباح الشهر
```dart
final monthRevenue = revenueProvider.monthRevenue;
```

### تفاصيل حسب المصدر
```dart
final ticketRevenue = revenueProvider.ticketRevenue;
final walletRevenue = revenueProvider.walletRechargeRevenue;
final transferRevenue = revenueProvider.transferRevenue;
```

### المعاملات الأخيرة
```dart
final transactions = revenueProvider.transactions;
// List<RevenueTransaction>
```

---

## الملفات المهمة

1. **نموذج الأرباح**: `lib/core/models/revenue_model.dart`
2. **مزود الأرباح**: `lib/features/admin/providers/revenue_provider.dart`
3. **لوحة التحكم**: `lib/features/admin/presentation/pages/revenue_dashboard_screen.dart`
4. **التوثيق**: `REVENUE_SYSTEM.md`

---

## نصائح مهمة

1. **دائماً استخدم `await`** عند تسجيل الأرباح
2. **تحقق من `context.mounted`** قبل استخدام context بعد async
3. **احفظ البيانات** بعد كل عملية
4. **راقب الأداء** - لا تسجل عمليات غير ضرورية
5. **اختبر السيناريوهات** قبل الإطلاق

---

## الخطوات التالية

1. ✅ تفعيل تسجيل الأرباح في جميع العمليات
2. 🔄 إضافة زر للوحة الأرباح في واجهة الأدمن
3. 📊 إنشاء تقارير تفصيلية
4. 📧 إرسال تقارير دورية بالبريد
5. 📱 إشعارات عند الوصول لأهداف معينة

---

## أمثلة إضافية

### إضافة زر في ProfileScreen للأدمن
```dart
if (isAdmin) {
  ListTile(
    leading: const Icon(Icons.analytics),
    title: const Text('لوحة الأرباح'),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: () => Navigator.pushNamed(context, AppRouter.revenueDashboard),
  ),
}
```

### عرض إحصائيات سريعة في HomeScreen
```dart
Consumer<RevenueProvider>(
  builder: (context, revenue, _) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStat('أرباح اليوم', '${revenue.todayRevenue.toStringAsFixed(0)} ج.م'),
            _buildStat('المستخدمون', '${revenue.activeUsersToday}'),
            _buildStat('بريميوم', '${revenue.premiumUsers}'),
          ],
        ),
      ),
    );
  },
)
```

---

**تم إنشاء هذا الدليل لمساعدتك في تطبيق نظام الأرباح بسهولة!** 🚀

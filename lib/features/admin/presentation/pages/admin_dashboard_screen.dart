import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/auth/providers/auth_provider.dart';
import 'package:metro_ticketing/features/admin/providers/revenue_provider.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/revenue_dashboard_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/users_management_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/ads_management_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/tickets_management_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/reports_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/admin_settings_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 900;

    // التحقق من صلاحيات الأدمن
    if (!authProvider.isAdmin) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/admin_login');
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      appBar: isMobile
          ? AppBar(
              title: const Text(
                'لوحة التحكم',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              backgroundColor: const Color(0xFF667eea),
              iconTheme: const IconThemeData(color: Colors.white),
              elevation: 0,
            )
          : null,
      drawer: isMobile
          ? Drawer(
              child: _buildSidebarContent(authProvider, isMobile: true),
            )
          : null,
      body: Row(
        children: [
          // Sidebar for Desktop
          if (!isMobile) _buildSidebar(authProvider),

          // Main Content
          Expanded(
            child: _buildMainContent(isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(AuthProvider authProvider) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF667eea),
            Color(0xFF764ba2),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: _buildSidebarContent(authProvider),
    );
  }

  Widget _buildSidebarContent(AuthProvider authProvider, {bool isMobile = false}) {
    return Container(
      decoration: isMobile
          ? const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                ],
              ),
            )
          : null,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                if (isMobile) const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  authProvider.userName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'مدير النظام',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(color: Colors.white24, height: 1),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _buildMenuItem(
                  icon: Icons.dashboard,
                  title: 'لوحة التحكم',
                  index: 0,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.analytics,
                  title: 'الأرباح والإحصائيات',
                  index: 1,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.people,
                  title: 'إدارة المستخدمين',
                  index: 2,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.campaign,
                  title: 'إدارة الإعلانات',
                  index: 3,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.confirmation_number,
                  title: 'إدارة التذاكر',
                  index: 4,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.assessment,
                  title: 'التقارير',
                  index: 5,
                  isMobile: isMobile,
                ),
                _buildMenuItem(
                  icon: Icons.settings,
                  title: 'الإعدادات',
                  index: 6,
                  isMobile: isMobile,
                ),
              ],
            ),
          ),

          const Divider(color: Colors.white24, height: 1),

          // Logout Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () => _logout(authProvider),
              icon: const Icon(Icons.logout),
              label: const Text('تسجيل الخروج'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.2),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required int index,
    required bool isMobile,
  }) {
    final isSelected = _selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() => _selectedIndex = index);
            if (isMobile) {
              Navigator.pop(context); // Close drawer on mobile
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: Colors.white,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    width: 4,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(bool isMobile) {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardTab(isMobile);
      case 1:
        return _buildRevenueTab();
      case 2:
        return _buildUsersTab();
      case 3:
        return _buildAdsTab();
      case 4:
        return _buildTicketsTab();
      case 5:
        return _buildReportsTab();
      case 6:
        return _buildSettingsTab();
      default:
        return _buildDashboardTab(isMobile);
    }
  }

  Widget _buildDashboardTab(bool isMobile) {
    return Consumer<RevenueProvider>(
      builder: (context, revenueProvider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              if (!isMobile) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'لوحة التحكم',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'نظرة عامة على أداء التطبيق',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.refresh),
                      label: const Text('تحديث'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],

              // Stats Cards
              if (isMobile)
                Column(
                  children: [
                    _buildStatCard(
                      title: 'إجمالي الأرباح',
                      value: '${revenueProvider.totalRevenue.toStringAsFixed(0)} ج.م',
                      icon: Icons.attach_money,
                      color: Colors.green,
                      trend: '+15%',
                    ),
                    const SizedBox(height: 16),
                    _buildStatCard(
                      title: 'أرباح اليوم',
                      value: '${revenueProvider.todayRevenue.toStringAsFixed(0)} ج.م',
                      icon: Icons.today,
                      color: Colors.blue,
                      trend: '+8%',
                    ),
                    const SizedBox(height: 16),
                    _buildStatCard(
                      title: 'المستخدمون',
                      value: '${revenueProvider.totalUsers}',
                      icon: Icons.people,
                      color: Colors.purple,
                      trend: '+12%',
                    ),
                    const SizedBox(height: 16),
                    _buildStatCard(
                      title: 'Premium',
                      value: '${revenueProvider.premiumUsers}',
                      icon: Icons.workspace_premium,
                      color: Colors.orange,
                      trend: '+5%',
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        title: 'إجمالي الأرباح',
                        value: '${revenueProvider.totalRevenue.toStringAsFixed(0)} ج.م',
                        icon: Icons.attach_money,
                        color: Colors.green,
                        trend: '+15%',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildStatCard(
                        title: 'أرباح اليوم',
                        value: '${revenueProvider.todayRevenue.toStringAsFixed(0)} ج.م',
                        icon: Icons.today,
                        color: Colors.blue,
                        trend: '+8%',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildStatCard(
                        title: 'المستخدمون',
                        value: '${revenueProvider.totalUsers}',
                        icon: Icons.people,
                        color: Colors.purple,
                        trend: '+12%',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildStatCard(
                        title: 'Premium',
                        value: '${revenueProvider.premiumUsers}',
                        icon: Icons.workspace_premium,
                        color: Colors.orange,
                        trend: '+5%',
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 32),

              // Charts and Recent Activity
              if (isMobile)
                Column(
                  children: [
                    _buildRevenueChart(),
                    const SizedBox(height: 16),
                    _buildRecentActivity(),
                  ],
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildRevenueChart(),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildRecentActivity(),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String trend,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  trend,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textMedium,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueChart() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'الأرباح الأسبوعية',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: _buildMonthlyRevenueChart(),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyRevenueChart() {
    return Consumer<RevenueProvider>(
      builder: (context, provider, child) {
        final weeklyData = provider.getWeeklyRevenue();
        
        if (weeklyData.isEmpty || weeklyData.values.every((v) => v == 0)) {
          return const Center(
            child: Text(
              'لا توجد بيانات كافية لعرض الرسم البياني',
              style: TextStyle(color: AppColors.textMedium),
            ),
          );
        }

        final maxValue = weeklyData.values.reduce((a, b) => a > b ? a : b);
        final safeMaxValue = maxValue == 0 ? 1.0 : maxValue;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: weeklyData.entries.map((entry) {
              final heightPercentage = entry.value / safeMaxValue;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        entry.value >= 1000 
                            ? '${(entry.value / 1000).toStringAsFixed(1)}k'
                            : entry.value.toStringAsFixed(0),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: double.infinity,
                        height: 140 * (heightPercentage < 0.1 && entry.value > 0 ? 0.1 : heightPercentage),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              AppColors.success,
                              Color(0xFF66BB6A),
                            ],
                          ),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.key,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.textMedium,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildRecentActivity() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'النشاط الأخير',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 24),
          _buildActivityItem(
            icon: Icons.person_add,
            title: 'مستخدم جديد',
            time: 'منذ 5 دقائق',
            color: Colors.blue,
          ),
          _buildActivityItem(
            icon: Icons.confirmation_number,
            title: 'شراء تذكرة',
            time: 'منذ 10 دقائق',
            color: Colors.green,
          ),
          _buildActivityItem(
            icon: Icons.account_balance_wallet,
            title: 'شحن محفظة',
            time: 'منذ 15 دقيقة',
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String time,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueTab() {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const RevenueDashboardScreen(),
        );
      },
    );
  }

  Widget _buildUsersTab() {
    return const UsersManagementScreen();
  }

  Widget _buildAdsTab() {
    return const AdsManagementScreen();
  }

  Widget _buildTicketsTab() {
    return const TicketsManagementScreen();
  }

  Widget _buildReportsTab() {
    return const ReportsScreen();
  }

  Widget _buildSettingsTab() {
    return const AdminSettingsScreen();
  }

  void _logout(AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج من لوحة التحكم؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              await authProvider.logout();
              if (!context.mounted) return;
              
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/admin_login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}



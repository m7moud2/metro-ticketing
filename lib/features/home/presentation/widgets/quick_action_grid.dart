import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';

class QuickActionGrid extends StatelessWidget {
  final Function(String route) onNavigate;

  const QuickActionGrid({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.3,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _buildCard(
          icon: Icons.map_outlined,
          title: 'مخطط الرحلات',
          color: Colors.indigo,
          route: '/trip_planner',
        ),
        _buildCard(
          icon: Icons.confirmation_number_outlined,
          title: 'تذاكري',
          color: AppColors.secondary,
          route: '/tickets',
        ),
        _buildCard(
          icon: Icons.traffic_outlined,
          title: 'حالة الخدمة',
          color: Colors.orange,
          route: '/service_status',
        ),
        _buildCard(
          icon: Icons.card_membership_outlined,
          title: 'الاشتراكات',
          color: Colors.teal,
          route: '/subscriptions',
        ),
        _buildCard(
          icon: Icons.account_balance_wallet_outlined,
          title: 'المحفظة',
          color: AppColors.accent,
          route: '/wallet',
        ),
        _buildCard(
          icon: Icons.nfc_outlined,
          title: 'دخول المحطة',
          color: AppColors.primary,
          route: '/nfc',
        ),
      ],
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required Color color,
    required String route,
  }) {
    return InkWell(
      onTap: () => onNavigate(route),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

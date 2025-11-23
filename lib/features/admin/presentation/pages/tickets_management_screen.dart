import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';

class TicketsManagementScreen extends StatefulWidget {
  const TicketsManagementScreen({super.key});

  @override
  State<TicketsManagementScreen> createState() => _TicketsManagementScreenState();
}

class _TicketsManagementScreenState extends State<TicketsManagementScreen> {
  final List<Map<String, dynamic>> _tickets = [
    {
      'id': 'TKT-001',
      'user': 'محمود عبدالكاوي',
      'from': 'محطة السادات',
      'to': 'محطة الشهداء',
      'price': 5.0,
      'status': 'used',
      'purchaseDate': '2024-01-15 10:30',
      'useDate': '2024-01-15 11:00',
      'type': 'single',
    },
    {
      'id': 'TKT-002',
      'user': 'أحمد محمد',
      'from': 'محطة رمسيس',
      'to': 'محطة العتبة',
      'price': 5.0,
      'status': 'active',
      'purchaseDate': '2024-01-20 14:20',
      'useDate': null,
      'type': 'single',
    },
    {
      'id': 'TKT-003',
      'user': 'سارة علي',
      'from': 'محطة الجيزة',
      'to': 'محطة فيصل',
      'price': 7.0,
      'status': 'expired',
      'purchaseDate': '2024-01-10 09:15',
      'useDate': null,
      'type': 'single',
    },
  ];

  String _filterStatus = 'all';

  @override
  Widget build(BuildContext context) {
    final filteredTickets = _tickets.where((ticket) {
      return _filterStatus == 'all' || ticket['status'] == _filterStatus;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildFilterChips(),
          _buildStatsCards(),
          Expanded(
            child: _buildTicketsList(filteredTickets),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.confirmation_number, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'إدارة التذاكر',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'متابعة وإدارة جميع التذاكر المباعة',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('الكل', 'all'),
            const SizedBox(width: 8),
            _buildFilterChip('نشطة', 'active'),
            const SizedBox(width: 8),
            _buildFilterChip('مستخدمة', 'used'),
            const SizedBox(width: 8),
            _buildFilterChip('منتهية', 'expired'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _filterStatus == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) => setState(() => _filterStatus = value),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textDark,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildStatsCards() {
    final totalTickets = _tickets.length;
    final activeTickets = _tickets.where((t) => t['status'] == 'active').length;
    final usedTickets = _tickets.where((t) => t['status'] == 'used').length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'إجمالي التذاكر',
              totalTickets.toString(),
              Icons.confirmation_number,
              Colors.blue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'نشطة',
              activeTickets.toString(),
              Icons.check_circle,
              Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'مستخدمة',
              usedTickets.toString(),
              Icons.done_all,
              Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMedium,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTicketsList(List<Map<String, dynamic>> tickets) {
    if (tickets.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: AppColors.textMedium),
            SizedBox(height: 16),
            Text(
              'لا توجد تذاكر',
              style: TextStyle(fontSize: 16, color: AppColors.textMedium),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return _buildTicketCard(tickets[index]);
      },
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticket) {
    Color statusColor;
    String statusLabel;
    
    switch (ticket['status']) {
      case 'active':
        statusColor = Colors.green;
        statusLabel = 'نشطة';
        break;
      case 'used':
        statusColor = Colors.orange;
        statusLabel = 'مستخدمة';
        break;
      case 'expired':
        statusColor = Colors.red;
        statusLabel = 'منتهية';
        break;
      default:
        statusColor = Colors.grey;
        statusLabel = 'غير معروف';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.confirmation_number,
                color: statusColor,
                size: 28,
              ),
            ),
            title: Row(
              children: [
                Text(
                  ticket['id'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      fontSize: 12,
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text('المستخدم: ${ticket['user']}'),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.trip_origin, size: 16, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(ticket['from']),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16),
                    const SizedBox(width: 8),
                    Text(ticket['to']),
                  ],
                ),
                const SizedBox(height: 4),
                Text('تاريخ الشراء: ${ticket['purchaseDate']}'),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${ticket['price']} ج.م',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                if (ticket['useDate'] != null)
                  Text(
                    'استخدمت: ${ticket['useDate']}',
                    style: const TextStyle(
                      fontSize: 10,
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
}

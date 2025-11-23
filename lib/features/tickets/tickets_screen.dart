import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/tickets/data/models/ticket_model.dart';
import 'package:metro_ticketing/features/tickets/presentation/widgets/ticket_card.dart';
import 'package:metro_ticketing/features/tickets/presentation/widgets/ticket_details_sheet.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<MetroTicket> _tickets = [
    MetroTicket(
      id: '1001',
      from: 'المحطة المركزية',
      to: 'العتبة',
      price: 5.00,
      date: DateTime.now(),
      status: TicketStatus.active,
      qrCode: 'ABCD1234',
    ),
    MetroTicket(
      id: '998',
      from: 'حلوان',
      to: 'المعادي',
      price: 7.00,
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: TicketStatus.used,
      qrCode: 'USED123',
    ),
    MetroTicket(
      id: '850',
      from: 'الشهداء',
      to: 'سراي القبة',
      price: 5.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      status: TicketStatus.expired,
      qrCode: 'EXP456',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تذاكري'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'التذاكر النشطة'),
            Tab(text: 'السجل السابق'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveTicketsList(),
          _buildHistoryTicketsList(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _purchaseNewTicket,
        label: const Text('شراء تذكرة'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildActiveTicketsList() {
    final activeTickets = _tickets.where((t) => t.status == TicketStatus.active).toList();
    
    if (activeTickets.isEmpty) {
      return _buildEmptyState('لا توجد تذاكر نشطة حالياً');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: activeTickets.length,
      itemBuilder: (context, index) => TicketCard(
        ticket: activeTickets[index],
        onTap: () => _showTicketDetails(activeTickets[index]),
      ),
    );
  }

  Widget _buildHistoryTicketsList() {
    final historyTickets = _tickets.where((t) => t.status != TicketStatus.active).toList();

    if (historyTickets.isEmpty) {
      return _buildEmptyState('لا يوجد سجل تذاكر سابق');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: historyTickets.length,
      itemBuilder: (context, index) => TicketCard(
        ticket: historyTickets[index],
        onTap: () => _showTicketDetails(historyTickets[index]),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.confirmation_number_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(fontSize: 16, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  void _showTicketDetails(MetroTicket ticket) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TicketDetailsSheet(ticket: ticket),
    );
  }

  void _purchaseNewTicket() {
    Navigator.pushNamed(context, '/buy_ticket').then((value) {
      if (value != null && value is List<MetroTicket>) {
        setState(() {
          _tickets.insertAll(0, value);
        });
      }
    });
  }
}

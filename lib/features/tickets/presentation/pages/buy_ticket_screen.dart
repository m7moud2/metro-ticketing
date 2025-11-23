import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/core/constants/cairo_transport_data.dart';
import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';
import 'package:metro_ticketing/features/tickets/data/models/ticket_model.dart';
import 'package:metro_ticketing/features/tickets/data/models/transport_pricing.dart' as pricing;
import 'package:metro_ticketing/features/profile/presentation/providers/profile_provider.dart';
import 'package:metro_ticketing/features/wallet/providers/wallet_provider.dart';

class BuyTicketScreen extends StatefulWidget {
  const BuyTicketScreen({super.key});

  @override
  State<BuyTicketScreen> createState() => _BuyTicketScreenState();
}

class _BuyTicketScreenState extends State<BuyTicketScreen> {
  pricing.TransportType _selectedTransportType = pricing.TransportType.metro;
  Station? _fromStation;
  Station? _toStation;
  int _ticketCount = 1;
  TicketType _ticketType = TicketType.regular;
  bool _isProcessing = false;

  double get _ticketPrice {
    if (_fromStation == null || _toStation == null) return 0.0;
    
    final stationCount = _calculateStationCount();
    final isStudent = _ticketType == TicketType.student;
    
    return pricing.TransportPricing.calculatePrice(
      _selectedTransportType,
      stationCount,
      isStudent,
    );
  }

  int _calculateStationCount() {
    // حساب عدد المحطات بين المحطتين
    // هذا تبسيط - في التطبيق الحقيقي سنحسب المسار الفعلي
    return 5; // افتراضي
  }

  List<Station> get _availableStations {
    final lines = CairoTransportData.allLines.where((line) {
      switch (_selectedTransportType) {
        case pricing.TransportType.metro:
          return line.type == TransportType.metro;
        case pricing.TransportType.monorail:
          return line.type == TransportType.monorail;
        case pricing.TransportType.brt:
          return line.type == TransportType.brt;
      }
    }).toList();

    final allStations = <Station>[];
    final stationNames = <String>{};

    for (var line in lines) {
      for (var station in line.stations) {
        if (!stationNames.contains(station.name)) {
          stationNames.add(station.name);
          allStations.add(station);
        }
      }
    }

    allStations.sort((a, b) => a.name.compareTo(b.name));
    return allStations;
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = _ticketPrice * _ticketCount;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('شراء تذكرة', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTransportTypeSelector(),
            const SizedBox(height: 24),
            _buildStationSelector(),
            const SizedBox(height: 24),
            _buildTicketTypeSelector(),
            const SizedBox(height: 24),
            _buildTicketCountSelector(),
            const SizedBox(height: 24),
            _buildPriceSummary(totalPrice),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: _buildBottomSheet(totalPrice),
    );
  }

  Widget _buildTransportTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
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
            'اختر وسيلة المواصلات',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildTransportTypeButton(
                  pricing.TransportType.metro,
                  Icons.train,
                  'مترو',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTransportTypeButton(
                  pricing.TransportType.monorail,
                  Icons.tram,
                  'مونوريل',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTransportTypeButton(
                  pricing.TransportType.brt,
                  Icons.directions_bus,
                  'أتوبيس',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransportTypeButton(
    pricing.TransportType type,
    IconData icon,
    String label,
  ) {
    final isSelected = _selectedTransportType == type;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedTransportType = type;
          _fromStation = null;
          _toStation = null;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textLight.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textMedium,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.primary : AppColors.textMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStationSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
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
            'اختر محطات الرحلة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildStationField(
            label: 'من محطة',
            icon: Icons.trip_origin,
            station: _fromStation,
            onTap: () => _selectStation(true),
          ),
          const SizedBox(height: 16),
          _buildStationField(
            label: 'إلى محطة',
            icon: Icons.location_on,
            station: _toStation,
            onTap: () => _selectStation(false),
          ),
        ],
      ),
    );
  }

  Widget _buildStationField({
    required String label,
    required IconData icon,
    required Station? station,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.textLight.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMedium,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    station?.name ?? 'اختر المحطة',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: station != null ? AppColors.textDark : AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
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
            'نوع التذكرة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildTicketTypeItem(
            TicketType.regular,
            'تذكرة عادية',
            Icons.confirmation_number,
          ),
          _buildTicketTypeItem(
            TicketType.student,
            'تذكرة طالب (خصم 50%)',
            Icons.school,
          ),
          _buildTicketTypeItem(
            TicketType.senior,
            'تذكرة كبار السن (خصم 50%)',
            Icons.elderly,
          ),
        ],
      ),
    );
  }

  Widget _buildTicketTypeItem(TicketType type, String title, IconData icon) {
    final isSelected = _ticketType == type;
    return InkWell(
      onTap: () {
        if (type == TicketType.student) {
          // التحقق من حالة الطالب
          final profileProvider = context.read<ProfileProvider>();
          if (!profileProvider.isStudent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('يجب التحقق من حالة الطالب أولاً من صفحة الملف الشخصي'),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
            return;
          }
        }
        setState(() => _ticketType = type);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textLight.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.primary : AppColors.textLight,
            ),
            const SizedBox(width: 12),
            Icon(icon, color: isSelected ? AppColors.primary : AppColors.textMedium),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? AppColors.primary : AppColors.textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCountSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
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
            'عدد التذاكر',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCountButton(
                icon: Icons.remove,
                onPressed: _ticketCount > 1
                    ? () => setState(() => _ticketCount--)
                    : null,
              ),
              const SizedBox(width: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_ticketCount',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 32),
              _buildCountButton(
                icon: Icons.add,
                onPressed: _ticketCount < 10
                    ? () => setState(() => _ticketCount++)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCountButton({required IconData icon, VoidCallback? onPressed}) {
    return Container(
      decoration: BoxDecoration(
        color: onPressed != null ? AppColors.primary : AppColors.textLight.withOpacity(0.3),
        shape: BoxShape.circle,
        boxShadow: onPressed != null
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.textWhite),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildPriceSummary(double totalPrice) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'سعر التذكرة الواحدة',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textWhite,
                ),
              ),
              Text(
                '${_ticketPrice.toStringAsFixed(2)} جنيه',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white30),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'الإجمالي',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'شامل جميع الرسوم',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textWhite,
                    ),
                  ),
                ],
              ),
              Text(
                '${totalPrice.toStringAsFixed(2)} جنيه',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(double totalPrice) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _fromStation != null && _toStation != null && !_isProcessing
                ? _buyTicket
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: _isProcessing
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.textWhite,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text('جاري الشراء...'),
                    ],
                  )
                : Text(
                    'شراء التذاكر - ${totalPrice.toStringAsFixed(2)} جنيه',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  void _selectStation(bool isFrom) {
    final availableStations = _availableStations;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    isFrom ? 'اختر محطة البداية' : 'اختر محطة الوصول',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'محطات ${_selectedTransportType.arabicName} - ${availableStations.length} محطة',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF616161),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: availableStations.length,
                separatorBuilder: (context, index) => const Divider(height: 1, indent: 72),
                itemBuilder: (context, index) {
                  final station = availableStations[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _selectedTransportType == pricing.TransportType.metro
                            ? Icons.train
                            : _selectedTransportType == pricing.TransportType.monorail
                                ? Icons.tram
                                : Icons.directions_bus,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),
                    title: Text(
                      station.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF9E9E9E)),
                    onTap: () {
                      setState(() {
                        if (isFrom) {
                          _fromStation = station;
                        } else {
                          _toStation = station;
                        }
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _buyTicket() async {
    final walletProvider = context.read<WalletProvider>();
    final totalPrice = _ticketPrice * _ticketCount;

    // التحقق من الرصيد
    if (walletProvider.currentBalance < totalPrice) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رصيد غير كافٍ. يرجى شحن المحفظة أولاً'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      // خصم المبلغ من المحفظة
      await walletProvider.deductBalance(
        totalPrice,
        'شراء $_ticketCount تذكرة ${_selectedTransportType.arabicName}',
      );

      // Simulate purchase
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isProcessing = false);

        // Create tickets
        final tickets = List.generate(
          _ticketCount,
          (index) => MetroTicket(
            id: '${DateTime.now().millisecondsSinceEpoch + index}',
            from: _fromStation!.name,
            to: _toStation!.name,
            price: _ticketPrice,
            date: DateTime.now(),
            status: TicketStatus.active,
            qrCode: 'QR${DateTime.now().millisecondsSinceEpoch + index}',
          ),
        );

        Navigator.pop(context, tickets);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم شراء $_ticketCount تذكرة بنجاح'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}

enum TicketType {
  regular,
  student,
  senior,
}

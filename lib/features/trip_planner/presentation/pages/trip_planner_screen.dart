import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/constants/cairo_transport_data.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';
import 'package:metro_ticketing/features/trip_planner/domain/trip_calculator.dart';

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  Station? _startStation;
  Station? _endStation;
  TripRoute? _route;
  bool _calculating = false;

  void _calculateRoute() async {
    if (_startStation == null || _endStation == null) return;

    setState(() {
      _calculating = true;
      _route = null;
    });

    // Simulate delay for "thinking" effect
    await Future.delayed(const Duration(milliseconds: 600));

    final route = TripCalculator.findRoute(_startStation!, _endStation!);

    setState(() {
      _route = route;
      _calculating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مخطط الرحلات الذكي'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchSection(),
          Expanded(
            child: _calculating
                ? const Center(child: CircularProgressIndicator())
                : _buildResultSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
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
          _buildStationSelector(
            label: 'من محطة',
            icon: Icons.trip_origin,
            value: _startStation,
            onTap: () async {
              final station = await showSearch(
                context: context,
                delegate: StationSearchDelegate(),
              );
              if (station != null) setState(() => _startStation = station);
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const SizedBox(width: 40),
              Container(
                height: 20,
                width: 2,
                color: Colors.grey.withOpacity(0.3),
              ),
            ],
          ),
          const SizedBox(height: 4),
          _buildStationSelector(
            label: 'إلى محطة',
            icon: Icons.location_on,
            value: _endStation,
            onTap: () async {
              final station = await showSearch(
                context: context,
                delegate: StationSearchDelegate(),
              );
              if (station != null) setState(() => _endStation = station);
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: (_startStation != null && _endStation != null)
                  ? _calculateRoute
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: const Text(
                'عرض المسار',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStationSelector({
    required String label,
    required IconData icon,
    required Station? value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value?.name ?? 'اختر المحطة',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: value != null ? FontWeight.bold : FontWeight.normal,
                      color: value != null ? AppColors.textDark : Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildResultSection() {
    if (_route == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map_outlined, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'خطط رحلتك بسهولة',
              style: TextStyle(color: Colors.grey[500], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSummaryCard(),
        const SizedBox(height: 24),
        const Text(
          'تفاصيل الرحلة',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildTimeline(),
      ],
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSummaryItem(
              icon: Icons.timer,
              value: '${_route!.estimatedTimeMinutes} دقيقة',
              label: 'الزمن المتوقع',
              color: Colors.orange,
            ),
            _buildSummaryItem(
              icon: Icons.directions_subway,
              value: '${_route!.totalStations}',
              label: 'محطات',
              color: Colors.blue,
            ),
            _buildSummaryItem(
              icon: Icons.swap_calls,
              value: '${_route!.transferStations.length}',
              label: 'تحويلات',
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildTimeline() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _route!.path.length,
      itemBuilder: (context, index) {
        final station = _route!.path[index];
        final isFirst = index == 0;
        final isLast = index == _route!.path.length - 1;
        final isTransfer = _route!.transferStations.contains(station.name);
        
        // Determine Line Color
        // This is a simplification. In a real app, we'd track the line per segment more accurately in the UI loop.
        // For now, we'll try to find the line that this station belongs to in the context of the route.
        // We can look at the previous or next station to infer the line.
        Color lineColor = Colors.grey;
        if (!isLast) {
           final next = _route!.path[index+1];
           final line = TripCalculator.findCommonLine(station.name, next.name);
           if (line != null) lineColor = Color(line.color);
        } else if (!isFirst) {
           final prev = _route!.path[index-1];
           final line = TripCalculator.findCommonLine(prev.name, station.name);
           if (line != null) lineColor = Color(line.color);
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 40,
                child: Column(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: isTransfer ? Colors.white : (isFirst || isLast ? AppColors.primary : lineColor),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isTransfer ? Colors.black : (isFirst || isLast ? AppColors.primary : lineColor),
                          width: isTransfer ? 3 : 0,
                        ),
                      ),
                      child: isTransfer ? const Icon(Icons.swap_horiz, size: 10, color: Colors.black) : null,
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 4,
                          color: lineColor,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        station.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: isFirst || isLast || isTransfer ? FontWeight.bold : FontWeight.normal,
                          color: isTransfer ? Colors.red : AppColors.textDark,
                        ),
                      ),
                      if (isTransfer)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'تغيير الخط',
                            style: TextStyle(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class StationSearchDelegate extends SearchDelegate<Station?> {
  @override
  String get searchFieldLabel => 'ابحث عن محطة...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildList();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildList();
  }

  Widget _buildList() {
    final allStations = <Station>{};
    for (var line in CairoTransportData.lines) {
      allStations.addAll(line.stations);
    }
    
    // Filter unique by name to avoid duplicates in search
    final uniqueStations = <String, Station>{};
    for(var s in allStations) {
      uniqueStations[s.name] = s;
    }

    final results = uniqueStations.values.where(
      (s) => s.name.contains(query),
    ).toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final station = results[index];
        // Find lines for this station
        final lines = CairoTransportData.lines.where((l) => l.stations.any((s) => s.name == station.name)).toList();
        
        return ListTile(
          title: Text(station.name),
          subtitle: Row(
            children: lines.map((l) => Container(
              margin: const EdgeInsets.only(left: 4),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Color(l.color),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                l.name.split(' ').take(2).join(' '), // Short name
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            )).toList(),
          ),
          onTap: () => close(context, station),
        );
      },
    );
  }
}

// Helper extension for TripCalculator to expose findCommonLine publicly if needed, 
// or I should update TripCalculator to make it public.
// I'll assume I can update TripCalculator or just duplicate the logic briefly or cast.
// Actually, I defined `_findCommonLine` as private in TripCalculator. I should make it public.

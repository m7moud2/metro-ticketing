import 'package:flutter/material.dart';


class StationsScreen extends StatefulWidget {
  const StationsScreen({super.key});

  @override
  State<StationsScreen> createState() => _StationsScreenState();
}

class _StationsScreenState extends State<StationsScreen> {
  final List<MetroStation> _stations = [
    MetroStation(
      name: 'المحطة المركزية',
      line: MetroLine(name: 'الخط الأول', color: Colors.red),
      distance: 0.5,
    ),
    // إضافة باقي المحطات هنا...
    MetroStation(
      name: 'محطة أخرى',
      line: MetroLine(name: 'الخط الثاني', color: Colors.green),
      distance: 1.2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('محطات المترو'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: _buildStationsList(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.map),
        onPressed: () => _showStationMap(),
      ),
    );
  }

  Widget _buildStationsList() {
    return ListView.builder(
      itemCount: _stations.length,
      itemBuilder: (context, index) => _buildStationCard(_stations[index]),
    );
  }

  Widget _buildStationCard(MetroStation station) {
    return Card(
      child: ListTile(
        leading: _buildLineIndicator(station.line),
        title: Text(station.name),
        subtitle: Text('${station.distance} كم'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => _navigateToStationDetails(station),
      ),
    );
  }

  Widget _buildLineIndicator(MetroLine line) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: line.color,
      ),
    );
  }

  void _navigateToStationDetails(MetroStation station) {
    debugPrint('تم الضغط على محطة: ${station.name}');
  }

  void _showStationMap() {
    debugPrint('تم الضغط على زر الخريطة');
  }
}

class MetroStation {
  final String name;
  final MetroLine line;
  final double distance;

  MetroStation(
      {required this.name, required this.line, required this.distance});
}

class MetroLine {
  final String name;
  final Color color;

  MetroLine({required this.name, required this.color});
}

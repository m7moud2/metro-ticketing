enum TransportType { metro, monorail, brt }

class TransportLine {
  final String id;
  final String name;
  final TransportType type;
  final int color; // Hex color
  final List<Station> stations;

  const TransportLine({
    required this.id,
    required this.name,
    required this.type,
    required this.color,
    required this.stations,
  });
}

class Station {
  final String id;
  final String name;
  final String? interchangeLineId; // If it's an interchange station

  const Station({
    required this.id,
    required this.name,
    this.interchangeLineId,
  });
}

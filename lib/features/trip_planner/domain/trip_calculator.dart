import 'dart:collection';
import 'package:metro_ticketing/core/constants/cairo_transport_data.dart';
import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';

class TripRoute {
  final List<Station> path;
  final List<String> transferStations;
  final List<TransportLine> linesUsed;
  final int totalStations;
  final int estimatedTimeMinutes; // Rough estimate: 2 mins per station + 5 mins per transfer

  TripRoute({
    required this.path,
    required this.transferStations,
    required this.linesUsed,
    required this.totalStations,
    required this.estimatedTimeMinutes,
  });
}

class TripCalculator {
  // Build a graph where nodes are Station IDs and edges are connections
  // Connections exist if:
  // 1. Stations are adjacent on the same line.
  // 2. Stations are the "same" physical location (Interchange).
  //    (In our data, interchanges are marked by `interchangeLineId` but ideally we should map them better.
  //     For simplicity, we will treat stations with the same NAME as connected if they are on different lines,
  //     OR use the explicit interchange logic if we had it fully mapped.
  //     Current data has `interchangeLineId` but that's a bit weak.
  //     BETTER APPROACH: Map all stations by Name. If "Sadat" exists on Line 1 and Line 2, they are connected.)

  static TripRoute? findRoute(Station startStation, Station endStation) {
    if (startStation.name == endStation.name) return null;

    // 1. Build Adjacency Graph
    final Map<String, List<String>> graph = {}; // StationName -> [NeighborStationNames]
    final Map<String, TransportLine> stationLineMap = {}; // StationName -> Line (First found)

    // Helper to add edge
    void addEdge(String u, String v) {
      if (!graph.containsKey(u)) graph[u] = [];
      if (!graph.containsKey(v)) graph[v] = [];
      if (!graph[u]!.contains(v)) graph[u]!.add(v);
      if (!graph[v]!.contains(u)) graph[v]!.add(u);
    }

    for (var line in CairoTransportData.lines) {
      for (int i = 0; i < line.stations.length; i++) {
        final current = line.stations[i];
        stationLineMap[current.name] = line; // simplistic, but works for color lookup later

        // Connect to previous
        if (i > 0) {
          final prev = line.stations[i - 1];
          addEdge(current.name, prev.name);
        }
        // Connect to next
        if (i < line.stations.length - 1) {
          final next = line.stations[i + 1];
          addEdge(current.name, next.name);
        }
      }
    }

    // 2. BFS
    final Queue<String> queue = Queue<String>();
    final Map<String, String> cameFrom = {}; // Node -> Parent
    final Set<String> visited = {};

    queue.add(startStation.name);
    visited.add(startStation.name);

    bool found = false;

    while (queue.isNotEmpty) {
      final current = queue.removeFirst();
      if (current == endStation.name) {
        found = true;
        break;
      }

      for (final neighbor in graph[current] ?? []) {
        if (!visited.contains(neighbor)) {
          visited.add(neighbor);
          cameFrom[neighbor] = current;
          queue.add(neighbor);
        }
      }
    }

    if (!found) return null;

    // 3. Reconstruct Path
    List<String> pathNames = [];
    String? current = endStation.name;
    while (current != null) {
      pathNames.add(current);
      current = cameFrom[current];
    }
    pathNames = pathNames.reversed.toList();

    // 4. Enrich Data (Identify Lines and Transfers)
    List<Station> pathStations = [];
    List<TransportLine> linesUsed = [];
    List<String> transferStations = [];
    
    TransportLine? currentLine;

    for (int i = 0; i < pathNames.length; i++) {
      final stationName = pathNames[i];
      // Find the station object (we need to know which line it "belongs" to in the context of the trip)
      // This is tricky because "Sadat" is on Line 1 and Line 2.
      // We need to look ahead or behind to see which line connects i and i+1.
      
      TransportLine? lineForSegment;
      if (i < pathNames.length - 1) {
        final nextName = pathNames[i+1];
        lineForSegment = findCommonLine(stationName, nextName);
      } else if (i > 0) {
        final prevName = pathNames[i-1];
        lineForSegment = findCommonLine(prevName, stationName);
      }

      if (lineForSegment != null) {
        if (currentLine != null && currentLine != lineForSegment) {
           transferStations.add(stationName);
           if (!linesUsed.contains(lineForSegment)) linesUsed.add(lineForSegment);
        } else if (currentLine == null) {
           linesUsed.add(lineForSegment);
        }
        currentLine = lineForSegment;
      }
      
      // Just pick a representative station object
      pathStations.add(_findStationByName(stationName));
    }

    int totalStations = pathStations.length;
    int estimatedTime = (totalStations * 2) + (transferStations.length * 5);

    return TripRoute(
      path: pathStations,
      transferStations: transferStations,
      linesUsed: linesUsed,
      totalStations: totalStations,
      estimatedTimeMinutes: estimatedTime,
    );
  }

  static TransportLine? findCommonLine(String s1, String s2) {
    for (var line in CairoTransportData.lines) {
      bool hasS1 = line.stations.any((s) => s.name == s1);
      bool hasS2 = line.stations.any((s) => s.name == s2);
      if (hasS1 && hasS2) return line;
    }
    return null;
  }

  static Station _findStationByName(String name) {
    for (var line in CairoTransportData.lines) {
      for (var s in line.stations) {
        if (s.name == name) return s;
      }
    }
    return Station(id: 'unknown', name: name); // Should not happen
  }
}



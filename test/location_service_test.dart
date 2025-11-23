import 'package:flutter_test/flutter_test.dart';

import 'package:metro_ticketing/features/location/location_service.dart';

void main() {
  test('Test location service', () async {
    final station = await LocationService.getNearestMetroStation();
    expect(station, isA<String>());
  });
}

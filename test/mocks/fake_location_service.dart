import 'package:geolocator/geolocator.dart';
import 'package:fms/Module/location/location_service.dart';

class FakeLocationService implements LocationService {
  Position? _mockPosition;
  bool shouldThrow = false;

  @override
  Future<Position> getCurrentPosition() async {
    if (shouldThrow) {
      throw Exception('GPS Error');
    }
    if (_mockPosition != null) {
      return _mockPosition!;
    }
    // Default dummy position
    return Position(
      longitude: 127.0,
      latitude: 37.0,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      heading: 0,
      speed: 0,
      speedAccuracy: 0,
      altitudeAccuracy: 0,
      headingAccuracy: 0,
    );
  }

  // Test Helper
  void setMockPosition(Position position) {
    _mockPosition = position;
  }

  void setShouldThrow(bool value) {
    shouldThrow = value;
  }
}

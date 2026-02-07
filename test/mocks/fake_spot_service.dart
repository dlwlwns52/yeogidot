import 'package:fms/Module/db/hive_service.dart';
import 'package:fms/Module/db/hive_model.dart';
import 'package:fms/Module/utils/logger.dart';

class FakeSpotService implements SpotService {
  List<Spot> _spots = [];
  bool addSpotCalled = false;
  bool deleteSpotCalled = false;

  @override
  Future<List<Spot>> fetchAllSpots() async {
    return List.from(_spots);
  }

  @override
  Future<void> addSpot(Spot spot) async {
    addSpotCalled = true;
    _spots.add(spot);
  }

  @override
  Future<void> updateSpot(int index, Spot updatedSpot) async {
    _spots[index] = updatedSpot;
  }

  @override
  Future<void> deleteSpot(int index) async {
    deleteSpotCalled = true;
    if (index < _spots.length) {
      _spots.removeAt(index);
    }
  }

  @override
  Future<void> clearAll() async {
    _spots.clear();
  }

  // Test Helper
  void setSpots(List<Spot> spots) {
    _spots = List.from(spots);
  }
}

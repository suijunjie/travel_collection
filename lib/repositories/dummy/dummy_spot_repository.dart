import '../../data/dummy_data.dart';
import '../../models/spot.dart';
import '../interfaces/spot_repository.dart';

class DummySpotRepository implements SpotRepository {
  @override
  Future<List<Spot>> getNearbySpots() async {
    return DummyData.nearbySpots;
  }

  @override
  Future<List<Spot>> getAllSpots() async {
    return DummyData.nearbySpots;
  }

  @override
  Future<Spot?> getSpotById(int id) async {
    try {
      return DummyData.nearbySpots.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}

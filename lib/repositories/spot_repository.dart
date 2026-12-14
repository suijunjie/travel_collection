import '../data/dummy_data.dart';
import '../models/spot.dart';

class SpotRepository {
  Future<List<Spot>> getNearbySpots() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return DummyData.nearbySpots;
  }
}

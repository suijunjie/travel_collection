import '../../models/spot.dart';

abstract interface class SpotRepository {
  Future<List<Spot>> getNearbySpots();

  Future<List<Spot>> getAllSpots();

  Future<Spot?> getSpotById(int id);
}

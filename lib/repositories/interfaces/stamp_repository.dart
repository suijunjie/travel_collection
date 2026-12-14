import '../../models/stamp_record.dart';

abstract interface class StampRepository {
  Future<List<StampRecord>> getRecentStamps();

  Future<List<StampRecord>> getAllStamps();

  Future<void> saveStamp(StampRecord stamp);

  Future<void> deleteStamp(int id);
}

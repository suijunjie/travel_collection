import '../../data/dummy_data.dart';
import '../../models/stamp_record.dart';
import '../interfaces/stamp_repository.dart';

class DummyStampRepository implements StampRepository {
  @override
  Future<List<StampRecord>> getRecentStamps() async {
    return DummyData.recentStamps;
  }

  @override
  Future<List<StampRecord>> getAllStamps() async {
    return DummyData.recentStamps;
  }

  @override
  Future<void> saveStamp(StampRecord stamp) async {}

  @override
  Future<void> deleteStamp(int id) async {}
}

import '../data/dummy_data.dart';
import '../models/stamp_record.dart';

class StampRepository {
  Future<List<StampRecord>> getRecentStamps() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return DummyData.recentStamps;
  }
}

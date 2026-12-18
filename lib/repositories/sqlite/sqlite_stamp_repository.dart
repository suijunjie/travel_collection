import '../../database/database_helper.dart';
import '../../models/stamp_record.dart';
import '../interfaces/stamp_repository.dart';

class SqliteStampRepository implements StampRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  @override
  Future<List<StampRecord>> getAllStamps() async {
    return _db.getStamps();
  }

  @override
  Future<List<StampRecord>> getRecentStamps() async {
    final stamps = await _db.getStamps();

    return stamps.take(5).toList();
  }

  @override
  Future<void> saveStamp(StampRecord stamp) async {
    await _db.insertStamp(stamp);
  }

  @override
  Future<void> deleteStamp(int id) async {
    await _db.deleteStamp(id);
  }
}

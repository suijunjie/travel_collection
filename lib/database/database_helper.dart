import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/stamp_record.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'tabikore.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE stamp_records (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            spot_id INTEGER NOT NULL UNIQUE,
            spot_name TEXT NOT NULL,
            photo_path TEXT NOT NULL,
            stamp_image_path TEXT NOT NULL,
            acquired_at TEXT NOT NULL,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
          )
        ''');
      },
    );

    return _database!;
  }

  Future<int> insertStamp(StampRecord stamp) async {
    final db = await database;

    return db.transaction((txn) async {
      return txn.insert('stamp_records', {
        'spot_id': stamp.spotId,
        'spot_name': stamp.spotName,
        'photo_path': stamp.imagePath,
        'stamp_image_path': stamp.stampImagePath,
        'acquired_at': stamp.acquiredAt.toIso8601String(),
        'latitude': stamp.latitude,
        'longitude': stamp.longitude,
      });
    });
  }

  Future<List<StampRecord>> getStamps() async {
    final db = await database;

    final rows = await db.query('stamp_records', orderBy: 'acquired_at DESC');

    return rows.map((row) {
      return StampRecord(
        id: row['id'] as int,
        spotId: row['spot_id'] as int,
        spotName: row['spot_name'] as String,
        imagePath: row['photo_path'] as String,
        stampImagePath: row['stamp_image_path'] as String,
        acquiredAt: DateTime.parse(row['acquired_at'] as String),
        latitude: (row['latitude'] as num).toDouble(),
        longitude: (row['longitude'] as num).toDouble(),
      );
    }).toList();
  }

  Future<void> deleteStamp(int id) async {
    final db = await database;

    await db.delete('stamp_records', where: 'id = ?', whereArgs: [id]);
  }
}

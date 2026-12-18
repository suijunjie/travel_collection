import 'package:freezed_annotation/freezed_annotation.dart';

part 'stamp_record.freezed.dart';
part 'stamp_record.g.dart';

@freezed
abstract class StampRecord with _$StampRecord {
  const factory StampRecord({
    required int id,

    required int spotId,

    required String spotName,

    required String imagePath,

    @Default('') String stampImagePath,

    required DateTime acquiredAt,

    required double latitude,

    required double longitude,
  }) = _StampRecord;

  factory StampRecord.fromJson(Map<String, dynamic> json) =>
      _$StampRecordFromJson(json);
}

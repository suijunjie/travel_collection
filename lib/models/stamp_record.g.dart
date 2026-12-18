// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stamp_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StampRecord _$StampRecordFromJson(Map<String, dynamic> json) => _StampRecord(
  id: (json['id'] as num).toInt(),
  spotId: (json['spotId'] as num).toInt(),
  spotName: json['spotName'] as String,
  imagePath: json['imagePath'] as String,
  stampImagePath: json['stampImagePath'] as String? ?? '',
  acquiredAt: DateTime.parse(json['acquiredAt'] as String),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
);

Map<String, dynamic> _$StampRecordToJson(_StampRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'spotId': instance.spotId,
      'spotName': instance.spotName,
      'imagePath': instance.imagePath,
      'stampImagePath': instance.stampImagePath,
      'acquiredAt': instance.acquiredAt.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

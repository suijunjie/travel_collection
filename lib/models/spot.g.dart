// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Spot _$SpotFromJson(Map<String, dynamic> json) => _Spot(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  category: json['category'] as String,
  prefecture: json['prefecture'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  distanceKm: (json['distanceKm'] as num).toDouble(),
  visited: json['visited'] as bool,
);

Map<String, dynamic> _$SpotToJson(_Spot instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'prefecture': instance.prefecture,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'distanceKm': instance.distanceKm,
  'visited': instance.visited,
};

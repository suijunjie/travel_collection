// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TravelPlan _$TravelPlanFromJson(Map<String, dynamic> json) => _TravelPlan(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  travelDate: DateTime.parse(json['travelDate'] as String),
  spotCount: (json['spotCount'] as num).toInt(),
  spotIds: (json['spotIds'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$TravelPlanToJson(_TravelPlan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'travelDate': instance.travelDate.toIso8601String(),
      'spotCount': instance.spotCount,
      'spotIds': instance.spotIds,
    };

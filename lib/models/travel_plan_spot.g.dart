// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_plan_spot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TravelPlanSpot _$TravelPlanSpotFromJson(Map<String, dynamic> json) =>
    _TravelPlanSpot(
      id: (json['id'] as num).toInt(),
      planId: (json['planId'] as num).toInt(),
      spotId: (json['spotId'] as num).toInt(),
      orderNo: (json['orderNo'] as num).toInt(),
      checkedInAt: json['checkedInAt'] == null
          ? null
          : DateTime.parse(json['checkedInAt'] as String),
    );

Map<String, dynamic> _$TravelPlanSpotToJson(_TravelPlanSpot instance) =>
    <String, dynamic>{
      'id': instance.id,
      'planId': instance.planId,
      'spotId': instance.spotId,
      'orderNo': instance.orderNo,
      'checkedInAt': instance.checkedInAt?.toIso8601String(),
    };

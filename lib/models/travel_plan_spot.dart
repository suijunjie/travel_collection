import 'package:freezed_annotation/freezed_annotation.dart';

part 'travel_plan_spot.freezed.dart';
part 'travel_plan_spot.g.dart';

@freezed
abstract class TravelPlanSpot with _$TravelPlanSpot {
  const factory TravelPlanSpot({
    required int id,

    required int planId,

    required int spotId,

    required int orderNo,

    DateTime? checkedInAt,
  }) = _TravelPlanSpot;

  factory TravelPlanSpot.fromJson(Map<String, dynamic> json) =>
      _$TravelPlanSpotFromJson(json);
}

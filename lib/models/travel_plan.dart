import 'package:freezed_annotation/freezed_annotation.dart';

part 'travel_plan.freezed.dart';
part 'travel_plan.g.dart';

@freezed
abstract class TravelPlan with _$TravelPlan {
  const factory TravelPlan({
    required int id,

    required String title,

    required DateTime travelDate,

    required int spotCount,

    required List<int> spotIds,
  }) = _TravelPlan;

  factory TravelPlan.fromJson(Map<String, dynamic> json) =>
      _$TravelPlanFromJson(json);
}

extension TravelPlanExtension on TravelPlan {
  int get remainingDays {
    return travelDate.difference(DateTime.now()).inDays;
  }
}

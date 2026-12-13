import 'package:freezed_annotation/freezed_annotation.dart';

part 'spot.freezed.dart';
part 'spot.g.dart';

@freezed
abstract class Spot with _$Spot {
  const factory Spot({
    required int id,

    required String name,

    required String category,

    required String prefecture,

    required double latitude,

    required double longitude,

    required double distanceKm,

    required bool visited,
  }) = _Spot;

  factory Spot.fromJson(Map<String, dynamic> json) => _$SpotFromJson(json);
}

extension SpotExtension on Spot {
  String get distanceText {
    if (distanceKm < 1) {
      return '${(distanceKm * 1000).round()}m';
    }

    return '${distanceKm.toStringAsFixed(1)}km';
  }
}

import '../models/spot.dart';
import '../models/stamp_record.dart';
import '../models/travel_plan.dart';

class DummyData {
  static final TravelPlan nextTravelPlan = TravelPlan(
    id: 1,
    title: '長野寺社巡り',
    travelDate: DateTime(2027, 5, 3),
    spotCount: 3,
    spotIds: [1, 2, 3],
  );

  static const List<Spot> nearbySpots = [
    Spot(
      id: 9999,
      name: 'テスト観光スポット1',
      category: '公園',
      prefecture: 'テスト用',
      latitude: 36.650000,
      longitude: 138.180000,
      distanceKm: 0,
      visited: false,
    ),
    Spot(
      id: 9998,
      name: 'テスト観光スポット2',
      category: '公園',
      prefecture: 'テスト用2',
      latitude: 36.650000,
      longitude: 138.180000,
      distanceKm: 0,
      visited: false,
    ),

    Spot(
      id: 9997,
      name: 'テスト観光スポット3',
      category: '公園',
      prefecture: 'テスト用',
      latitude: 36.650000,
      longitude: 138.180000,
      distanceKm: 0,
      visited: false,
    ),

    Spot(
      id: 1,
      name: '善光寺',
      category: '寺社',
      prefecture: '長野県',
      latitude: 36.6618,
      longitude: 138.1889,
      distanceKm: 0.25,
      visited: false,
    ),

    Spot(
      id: 2,
      name: '松本城',
      category: '城',
      prefecture: '長野県',
      latitude: 36.2381,
      longitude: 137.9691,
      distanceKm: 1.2,
      visited: true,
    ),

    Spot(
      id: 3,
      name: '戸隠神社',
      category: '寺社',
      prefecture: '長野県',
      latitude: 36.7440,
      longitude: 138.0850,
      distanceKm: 3.8,
      visited: false,
    ),

    Spot(
      id: 4,
      name: '草津温泉',
      category: '温泉',
      prefecture: '群馬県',
      latitude: 36.6200,
      longitude: 138.5960,
      distanceKm: 10.2,
      visited: false,
    ),
  ];

  static final List<StampRecord> recentStamps = [
    StampRecord(
      id: 1,
      spotId: 1,
      spotName: '善光寺',
      imagePath: '',
      acquiredAt: DateTime(2026, 10, 10),
      latitude: 36.6618,
      longitude: 138.1889,
    ),

    StampRecord(
      id: 2,
      spotId: 2,
      spotName: '松本城',
      imagePath: '',
      acquiredAt: DateTime(2026, 9, 20),
      latitude: 36.2381,
      longitude: 137.9691,
    ),

    StampRecord(
      id: 3,
      spotId: 3,
      spotName: '戸隠神社',
      imagePath: '',
      acquiredAt: DateTime(2026, 8, 15),
      latitude: 36.7440,
      longitude: 138.0850,
    ),
  ];
}

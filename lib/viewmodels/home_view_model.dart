import 'package:flutter/material.dart';

import '../models/spot.dart';
import '../models/stamp_record.dart';
import '../models/travel_plan.dart';
import '../repositories/interfaces/spot_repository.dart';
import '../repositories/interfaces/stamp_repository.dart';
import '../repositories/interfaces/travel_plan_repository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required this.travelPlanRepository,
    required this.spotRepository,
    required this.stampRepository,
  });

  final TravelPlanRepository travelPlanRepository;

  final SpotRepository spotRepository;

  final StampRepository stampRepository;

  TravelPlan? _nextTravelPlan;
  int _stampCount = 0;

  int get stampCount => _stampCount;

  List<Spot> _nearbySpots = [];

  List<StampRecord> _recentStamps = [];

  bool _isLoading = false;

  TravelPlan? get nextTravelPlan => _nextTravelPlan;

  List<Spot> get nearbySpots => _nearbySpots;

  List<StampRecord> get recentStamps => _recentStamps;

  bool get isLoading => _isLoading;

  double get progressRate {
    const total = 120;

    return (_stampCount / total).clamp(0.0, 1.0);
  }

  Future<void> load() async {
    _isLoading = true;

    notifyListeners();

    _nextTravelPlan = await travelPlanRepository.getNextTravelPlan();

    _nearbySpots = await spotRepository.getNearbySpots();

    _recentStamps = await stampRepository.getRecentStamps();

    final allStamps = await stampRepository.getAllStamps();

    _stampCount = allStamps.length;

    _isLoading = false;

    notifyListeners();
  }
}

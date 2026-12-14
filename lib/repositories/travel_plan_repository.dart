import '../data/dummy_data.dart';
import '../models/travel_plan.dart';

class TravelPlanRepository {
  Future<TravelPlan?> getNextTravelPlan() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return DummyData.nextTravelPlan;
  }
}

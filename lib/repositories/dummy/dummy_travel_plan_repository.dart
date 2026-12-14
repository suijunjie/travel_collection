import '../../data/dummy_data.dart';
import '../../models/travel_plan.dart';
import '../interfaces/travel_plan_repository.dart';

class DummyTravelPlanRepository implements TravelPlanRepository {
  @override
  Future<TravelPlan?> getNextTravelPlan() async {
    return DummyData.nextTravelPlan;
  }

  @override
  Future<List<TravelPlan>> getTravelPlans() async {
    return [DummyData.nextTravelPlan];
  }

  @override
  Future<void> saveTravelPlan(TravelPlan plan) async {}

  @override
  Future<void> deleteTravelPlan(int id) async {}
}

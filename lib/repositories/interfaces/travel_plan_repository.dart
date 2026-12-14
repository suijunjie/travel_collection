import '../../models/travel_plan.dart';

abstract interface class TravelPlanRepository {
  Future<TravelPlan?> getNextTravelPlan();

  Future<List<TravelPlan>> getTravelPlans();

  Future<void> saveTravelPlan(TravelPlan plan);

  Future<void> deleteTravelPlan(int id);
}

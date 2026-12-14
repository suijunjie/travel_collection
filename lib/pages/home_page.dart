import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/spot.dart';
import '../models/stamp_record.dart';
import '../models/travel_plan.dart';
import '../viewmodels/home_view_model.dart';
import 'spot_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, vm, child) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(16),

          children: [
            NextTravelCard(travelPlan: vm.nextTravelPlan),

            const SizedBox(height: 16),

            NearbySpotCard(spots: vm.nearbySpots),

            const SizedBox(height: 16),

            RecentStampCard(stamps: vm.recentStamps),

            const SizedBox(height: 16),

            CollectionProgressCard(progress: vm.progressRate),
          ],
        );
      },
    );
  }
}

class GreetingCard extends StatelessWidget {
  const GreetingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [
            Text('おかえりなさい'),

            SizedBox(height: 8),

            Text(
              '旅コレ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class NextTravelCard extends StatelessWidget {
  final TravelPlan? travelPlan;

  const NextTravelCard({super.key, required this.travelPlan});

  @override
  Widget build(BuildContext context) {
    if (travelPlan == null) {
      return const Card(
        child: Padding(padding: EdgeInsets.all(16), child: Text('旅行予定はありません')),
      );
    }

    return Card(
      child: ListTile(
        leading: const Icon(Icons.event),

        title: Text(travelPlan!.title),

        subtitle: Text('あと${travelPlan!.remainingDays}日'),
      ),
    );
  }
}

class NearbySpotCard extends StatelessWidget {
  final List<Spot> spots;

  const NearbySpotCard({super.key, required this.spots});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: spots.map((spot) {
          return ListTile(
            leading: Text(spot.category == '寺社' ? '⛩️' : '🏯'),

            title: Text(spot.name),

            subtitle: Text(spot.distanceText),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SpotDetailPage(spotId: spot.id),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}

class RecentStampCard extends StatelessWidget {
  final List<StampRecord> stamps;

  const RecentStampCard({super.key, required this.stamps});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: stamps.length,

        itemBuilder: (context, index) {
          final stamp = stamps[index];

          return SizedBox(
            width: 120,

            child: Card(child: Center(child: Text(stamp.spotName))),
          );
        },
      ),
    );
  }
}

class CollectionProgressCard extends StatelessWidget {
  final double progress;

  const CollectionProgressCard({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            LinearProgressIndicator(value: progress),

            const SizedBox(height: 8),

            Text('${(progress * 100).round()}%'),
          ],
        ),
      ),
    );
  }
}

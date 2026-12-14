import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/spot.dart';
import '../repositories/dummy/dummy_spot_repository.dart';
import '../repositories/dummy/dummy_stamp_repository.dart';
import '../viewmodels/spot_detail_view_model.dart';

class SpotDetailPage extends StatelessWidget {
  const SpotDetailPage({super.key, required this.spotId});

  final int spotId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SpotDetailViewModel(
        spotRepository: DummySpotRepository(),
        stampRepository: DummyStampRepository(),
      )..load(spotId),

      child: const _SpotDetailView(),
    );
  }
}

class _SpotDetailView extends StatelessWidget {
  const _SpotDetailView();

  @override
  Widget build(BuildContext context) {
    return Consumer<SpotDetailViewModel>(
      builder: (context, vm, child) {
        if (vm.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final spot = vm.spot;

        if (spot == null) {
          return const Scaffold(body: Center(child: Text('スポットが見つかりません')));
        }

        return Scaffold(
          appBar: AppBar(title: Text(spot.name)),

          body: ListView(
            padding: const EdgeInsets.all(16),

            children: [
              _HeroImage(),

              const SizedBox(height: 16),

              SpotInfoCard(spot: spot),

              const SizedBox(height: 16),

              CheckInCard(
                checkedIn: vm.isCheckedIn,

                onCheckIn: () => vm.checkIn(),
              ),

              const SizedBox(height: 16),

              PhotoCard(
                photoPath: vm.photoPath,

                onSelectPhoto: () {
                  // image_picker
                },
              ),

              const SizedBox(height: 16),

              StampCard(
                canCreateStamp: vm.canCreateStamp,

                onCreate: () => vm.createStamp(),
              ),

              const SizedBox(height: 16),

              VisitHistoryCard(),
            ],
          ),
        );
      },
    );
  }
}

class _HeroImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,

      decoration: BoxDecoration(
        color: Colors.green.shade50,

        borderRadius: BorderRadius.circular(16),
      ),

      child: const Center(child: Icon(Icons.photo, size: 80)),
    );
  }
}

class SpotInfoCard extends StatelessWidget {
  const SpotInfoCard({required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(spot.name, style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 12),

            Text('カテゴリ: ${spot.category}'),

            Text('都道府県: ${spot.prefecture}'),

            Text('距離: ${spot.distanceText}'),
          ],
        ),
      ),
    );
  }
}

class CheckInCard extends StatelessWidget {
  const CheckInCard({
    super.key,
    required this.checkedIn,
    required this.onCheckIn,
  });

  final bool checkedIn;

  final VoidCallback onCheckIn;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.location_pin),

                const SizedBox(width: 8),

                Text(checkedIn ? 'チェックイン済み' : '未チェックイン'),
              ],
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: checkedIn ? null : onCheckIn,

              icon: const Icon(Icons.check),

              label: Text(checkedIn ? '完了' : 'チェックイン'),
            ),
          ],
        ),
      ),
    );
  }
}

class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.photoPath,
    required this.onSelectPhoto,
  });

  final String? photoPath;

  final VoidCallback onSelectPhoto;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.camera_alt),

                SizedBox(width: 8),

                Text('写真'),
              ],
            ),

            const SizedBox(height: 16),

            if (photoPath != null)
              ListTile(
                leading: const Icon(Icons.photo),

                title: Text(photoPath!),
              ),

            FilledButton.icon(
              onPressed: onSelectPhoto,

              icon: const Icon(Icons.add_a_photo),

              label: const Text('写真を選択'),
            ),
          ],
        ),
      ),
    );
  }
}

class StampCard extends StatelessWidget {
  const StampCard({
    super.key,
    required this.canCreateStamp,
    required this.onCreate,
  });

  final bool canCreateStamp;

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.workspace_premium),

                SizedBox(width: 8),

                Text('スタンプ'),
              ],
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: canCreateStamp ? onCreate : null,

              icon: const Icon(Icons.auto_awesome),

              label: const Text('スタンプ作成'),
            ),
          ],
        ),
      ),
    );
  }
}

class VisitHistoryCard extends StatelessWidget {
  const VisitHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [
            Text('訪問履歴'),

            SizedBox(height: 16),

            ListTile(
              leading: Icon(Icons.history),
              title: Text('2026/10/10'),
              subtitle: Text('GPSチェックイン'),
            ),
          ],
        ),
      ),
    );
  }
}

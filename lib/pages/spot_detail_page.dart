import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../models/spot.dart';
import '../repositories/dummy/dummy_spot_repository.dart';
import '../repositories/sqlite/sqlite_stamp_repository.dart';
import '../services/location_service.dart';
import '../viewmodels/spot_detail_view_model.dart';
import '../widgets/custom_stamp_widget.dart';
import '../viewmodels/stamp_view_model.dart';
import '../viewmodels/home_view_model.dart';

class SpotDetailPage extends StatelessWidget {
  const SpotDetailPage({super.key, required this.spotId});

  final int spotId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SpotDetailViewModel(
        spotRepository: DummySpotRepository(),
        stampRepository: SqliteStampRepository(),
        locationService: LocationService(),
      )..load(spotId),

      child: const _SpotDetailView(),
    );
  }
}

class _SpotDetailView extends StatefulWidget {
  const _SpotDetailView();

  @override
  State<_SpotDetailView> createState() => _SpotDetailViewState();
}

class _SpotDetailViewState extends State<_SpotDetailView> {
  final GlobalKey _stampKey = GlobalKey();
  //画像保存メソッド
  Future<String> _saveStampImage() async {
    final targetContext = _stampKey.currentContext;

    if (targetContext == null) {
      throw StateError('スタンプ画像が表示されていません');
    }

    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 200),
    );

    await WidgetsBinding.instance.endOfFrame;

    final boundary = targetContext.findRenderObject() as RenderRepaintBoundary;

    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);

    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData == null) {
        throw StateError('PNG変換に失敗しました');
      }

      final bytes = byteData.buffer.asUint8List();

      final directory = await getApplicationDocumentsDirectory();

      final stampsDir = Directory(p.join(directory.path, 'stamps'));

      await stampsDir.create(recursive: true);

      final fileName = 'stamp_${DateTime.now().microsecondsSinceEpoch}.png';

      final file = File(p.join(stampsDir.path, fileName));

      await file.writeAsBytes(bytes, flush: true);

      return file.path;
    } finally {
      image.dispose();
    }
  }

  // ここに既存のbuild()を移動します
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

                message: vm.checkInMessage,
              ),

              const SizedBox(height: 16),

              PhotoCard(
                photoPath: vm.photoPath,
                isSaving: vm.isSavingPhoto,
                errorMessage: vm.photoError,
                onTakePhoto: () async {
                  final success = await vm.takePhoto();

                  if (!context.mounted) return;

                  if (success) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('写真を保存しました')));
                  }
                },
                onPickPhoto: () async {
                  final success = await vm.pickPhoto();

                  if (!context.mounted) return;

                  if (success) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('写真を保存しました')));
                  }
                },
              ),

              const SizedBox(height: 16),
              if (vm.canCreateStamp) ...[
                const SizedBox(height: 16),

                Center(
                  child: RepaintBoundary(
                    key: _stampKey,
                    child: CustomStampWidget(
                      spotName: vm.spot!.name,
                      category: vm.spot!.category,
                      photoPath: vm.photoPath!,
                      date: DateTime.now(),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
              ],

              StampCard(
                canCreateStamp: vm.canCreateStamp,
                onCreate: () async {
                  String? generatedPath;

                  try {
                    generatedPath = await _saveStampImage();

                    final success = await vm.createStamp(generatedPath);

                    if (!context.mounted) return;

                    if (success) {
                      await Future.wait([
                        context.read<StampViewModel>().refresh(),
                        context.read<HomeViewModel>().load(),
                      ]);

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('🎉 スタンプを取得しました！')),
                      );
                    }

                    if (!success) {
                      await File(generatedPath).delete();
                    }

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          success
                              ? '🎉 スタンプを取得しました！'
                              : vm.errorMessage ?? '登録に失敗しました',
                        ),
                      ),
                    );
                  } catch (e) {
                    if (generatedPath != null) {
                      final file = File(generatedPath);
                      if (await file.exists()) {
                        await file.delete();
                      }
                    }

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text('スタンプ作成エラー: $e')));
                  }
                },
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
  const SpotInfoCard({super.key, required this.spot});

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
    required this.message,
  });

  final bool checkedIn;
  final String? message;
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

            if (message != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(message!),
              ),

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
    required this.onTakePhoto,
    required this.onPickPhoto,
    required this.isSaving,
    this.errorMessage,
  });

  final String? photoPath;

  final VoidCallback onTakePhoto;

  final VoidCallback onPickPhoto;

  final bool isSaving;

  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photoPath != null && photoPath!.isNotEmpty;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.camera_alt),
                SizedBox(width: 8),
                Text(
                  '観光写真',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 16),

            if (hasPhoto)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(photoPath!),
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) {
                    return const SizedBox(
                      height: 120,
                      child: Center(child: Text('写真を表示できません')),
                    );
                  },
                ),
              )
            else
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_camera_outlined, size: 60),
                    SizedBox(height: 8),
                    Text('写真がありません'),
                  ],
                ),
              ),

            const SizedBox(height: 16),

            if (isSaving) const Center(child: CircularProgressIndicator()),

            if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),

            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: isSaving ? null : onTakePhoto,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('撮影'),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isSaving ? null : onPickPhoto,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('選択'),
                  ),
                ),
              ],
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

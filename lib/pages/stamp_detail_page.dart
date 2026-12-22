import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/stamp_record.dart';
import '../viewmodels/home_view_model.dart';
import '../viewmodels/stamp_view_model.dart';

class StampDetailPage extends StatefulWidget {
  const StampDetailPage({super.key, required this.stamp});

  final StampRecord stamp;

  @override
  State<StampDetailPage> createState() => _StampDetailPageState();
}

class _StampDetailPageState extends State<StampDetailPage> {
  bool _isDeleting = false;

  StampRecord get stamp => widget.stamp;

  String _formatDate(DateTime date) {
    final d = date.toLocal();

    String two(int value) => value.toString().padLeft(2, '0');

    return '${d.year}/${two(d.month)}/${two(d.day)} '
        '${two(d.hour)}:${two(d.minute)}';
  }

  // スタンプ削除
  Future<void> _deleteStamp() async {
    if (_isDeleting) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('スタンプを削除'),
          content: Text(
            '「${stamp.spotName}」のスタンプを削除しますか？\n'
            'この操作は取り消せません。',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('キャンセル'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('削除', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _isDeleting = true;
    });

    // 非同期処理の前にProviderを取得
    final stampVm = context.read<StampViewModel>();
    final homeVm = context.read<HomeViewModel>();

    try {
      final success = await stampVm.deleteStamp(stamp.id);

      if (!success) {
        throw StateError(stampVm.errorMessage ?? '削除に失敗しました');
      }

      // ホーム画面も更新
      await homeVm.load();

      if (!mounted) return;

      // 削除成功を呼び出し元へ通知
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('削除処理エラー: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('スタンプ詳細')),

      body: _isDeleting
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildTitle(context),

                      const SizedBox(height: 20),

                      _buildPhotoCard(),

                      const SizedBox(height: 20),

                      _buildStampCard(),

                      const SizedBox(height: 20),

                      _buildInfoCard(),

                      const SizedBox(height: 24),

                      // ID 9999のテストスタンプは
                      // 開発者メニューから削除する
                      if (stamp.spotId != 9999) _buildDeleteButton(),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  // 観光地名
  Widget _buildTitle(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.location_on,
          size: 40,
          color: Theme.of(context).colorScheme.primary,
        ),

        const SizedBox(height: 8),

        Text(
          stamp.spotName,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // 観光写真
  Widget _buildPhotoCard() {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              '📷 観光写真',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          AspectRatio(
            aspectRatio: 4 / 3,
            child: _ZoomableImage(path: stamp.imagePath),
          ),
        ],
      ),
    );
  }

  // 丸型スタンプ
  Widget _buildStampCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '🏆 取得スタンプ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: 240,
              height: 240,
              child: _ZoomableImage(path: stamp.stampImagePath),
            ),

            const SizedBox(height: 12),

            Text(
              stamp.spotName,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // 取得情報
  Widget _buildInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '取得情報',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Divider(),

            _infoRow(
              Icons.calendar_today,
              '取得日時',
              _formatDate(stamp.acquiredAt),
            ),

            const SizedBox(height: 12),

            _infoRow(Icons.place, '観光地', stamp.spotName),

            const SizedBox(height: 12),

            _infoRow(
              Icons.my_location,
              '緯度',
              stamp.latitude.toStringAsFixed(6),
            ),

            const SizedBox(height: 12),

            _infoRow(Icons.explore, '経度', stamp.longitude.toStringAsFixed(6)),

            const SizedBox(height: 12),

            _infoRow(Icons.numbers, 'スポットID', stamp.spotId.toString()),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22),

        const SizedBox(width: 12),

        SizedBox(width: 85, child: Text(label)),

        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  // 削除ボタン
  Widget _buildDeleteButton() {
    return OutlinedButton.icon(
      onPressed: _isDeleting ? null : _deleteStamp,
      icon: const Icon(Icons.delete_outline),
      label: const Text('スタンプを削除'),

      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.red,
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}

// 画像表示・拡大用Widget
class _ZoomableImage extends StatelessWidget {
  const _ZoomableImage({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) {
      return const Center(
        child: Icon(Icons.photo_outlined, size: 64, color: Colors.grey),
      );
    }

    return InteractiveViewer(
      minScale: 1.0,
      maxScale: 4.0,

      child: Image.file(
        File(path),
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          return const Center(
            child: Icon(
              Icons.broken_image_outlined,
              size: 64,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }
}

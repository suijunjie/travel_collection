import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/stamp_record.dart';
import '../viewmodels/stamp_view_model.dart';

class StampPage extends StatelessWidget {
  const StampPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StampViewModel>(
      builder: (context, vm, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'スタンプ帳 (${vm.stampCount}件)',
            ),
            actions: [
              IconButton(
                tooltip: '更新',
                onPressed: vm.isLoading
                    ? null
                    : vm.refresh,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),

          body: vm.isLoading && vm.stamps.isEmpty
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : vm.errorMessage != null &&
                      vm.stamps.isEmpty
                  ? _ErrorView(vm: vm)
                  : _StampGrid(vm: vm),
        );
      },
    );
  }
}

class _StampGrid extends StatelessWidget {
  const _StampGrid({
    required this.vm,
  });

  final StampViewModel vm;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: vm.refresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final columns = width >= 1200
              ? 5
              : width >= 900
                  ? 4
                  : width >= 600
                      ? 3
                      : 2;

          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (vm.isLoading)
                const SliverToBoxAdapter(
                  child: LinearProgressIndicator(),
                ),

              if (vm.errorMessage != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      vm.errorMessage!,
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),

              if (vm.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.collections_bookmark_outlined,
                          size: 72,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 16),

                        Text(
                          'まだスタンプがありません',
                          style: TextStyle(fontSize: 18),
                        ),

                        SizedBox(height: 8),

                        Text(
                          '観光スポットを訪問して\n'
                          'スタンプを取得しましょう！',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.all(12),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final stamp = vm.stamps[index];

                        return _StampCard(
                          stamp: stamp,
                        );
                      },
                      childCount: vm.stamps.length,
                    ),

                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.82,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
class _StampCard extends StatelessWidget {
  const _StampCard({
    required this.stamp,
  });

  final StampRecord stamp;

  String _formatDate(DateTime date) {
    final d = date.toLocal();

    return '${d.year}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,

      child: InkWell(
        onTap: () {
          _showDetail(context);
        },

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: stamp.stampImagePath.isNotEmpty
                  ? Image.file(
                      File(stamp.stampImagePath),
                      fit: BoxFit.cover,
                      cacheWidth: 500,
                      errorBuilder: (_, error, stack) {
                        return const Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            size: 48,
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Icon(
                        Icons.photo_outlined,
                        size: 48,
                      ),
                    ),
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stamp.spotName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    _formatDate(stamp.acquiredAt),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 500,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    stamp.spotName,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge,
                  ),

                  const SizedBox(height: 16),

                  if (stamp.stampImagePath.isNotEmpty)
                    InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: Image.file(
                        File(stamp.stampImagePath),
                        fit: BoxFit.contain,
                        errorBuilder: (_, error, stack) {
                          return const Icon(
                            Icons.broken_image,
                            size: 80,
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: 16),

                  Text(
                    '取得日: ${_formatDate(stamp.acquiredAt)}',
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '緯度: ${stamp.latitude.toStringAsFixed(5)}\n'
                    '経度: ${stamp.longitude.toStringAsFixed(5)}',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('閉じる'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.vm,
  });

  final StampViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),

            const SizedBox(height: 16),

            Text(
              vm.errorMessage ?? 'エラーが発生しました',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: vm.refresh,
              icon: const Icon(Icons.refresh),
              label: const Text('再試行'),
            ),
          ],
        ),
      ),
    );
  }
}
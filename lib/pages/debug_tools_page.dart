import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../database/database_helper.dart';
import '../services/debug_test_data_service.dart';
import '../viewmodels/home_view_model.dart';
import '../viewmodels/stamp_view_model.dart';

class DebugToolsPage extends StatefulWidget {
  const DebugToolsPage({super.key});

  @override
  State<DebugToolsPage> createState() => _DebugToolsPageState();
}

class _DebugToolsPageState extends State<DebugToolsPage> {
  final _service = DebugTestDataService();

  final _db = DatabaseHelper.instance;

  bool _isProcessing = false;

  String _message = '';

  Future<void> _refreshViewModels() async {
    await Future.wait([
      context.read<HomeViewModel>().load(),
      context.read<StampViewModel>().refresh(),
    ]);
  }

  // テストスタンプ登録
  Future<void> _createTestStamp() async {
    if (!kDebugMode || _isProcessing) return;

    setState(() {
      _isProcessing = true;
      _message = '';
    });

    try {
      final exists = await _db.hasDebugStamp();

      if (exists) {
        throw StateError('テストスタンプは既に登録されています');
      }

      final photoPath = await _service.createTestPhoto();

      final stampPath = await _service.createTestStampImage();

      await _db.insertDebugStamp(
        imagePath: photoPath,
        stampImagePath: stampPath,
      );

      if (!mounted) return;

      await _refreshViewModels();

      if (!mounted) return;

      setState(() {
        _message = '✅ テストスタンプを登録しました';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _message = '登録エラー: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  // テストスタンプ削除
  Future<void> _deleteTestStamp() async {
    if (!kDebugMode || _isProcessing) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('テストデータ削除'),
          content: const Text(
            'テストスタンプ(ID:9999)を削除しますか？\n'
            '通常のスタンプは削除しません。',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('キャンセル'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('削除'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _isProcessing = true;
      _message = '';
    });

    try {
      // SQLiteデータを先に削除
      await _db.deleteDebugStamp();

      // 削除後に画像を削除
      await _service.deleteTestImages();

      if (!mounted) return;

      await _refreshViewModels();

      if (!mounted) return;

      setState(() {
        _message = '✅ テストデータを削除しました';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _message = '削除エラー: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const Scaffold(body: Center(child: Text('利用できない画面です')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('開発者メニュー')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'この画面は開発専用です。\n'
                'テストスタンプをSQLiteに登録・削除できます。',
              ),
            ),
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
            onPressed: _isProcessing ? null : _createTestStamp,
            icon: const Icon(Icons.add_circle),
            label: const Text('テストスタンプ作成'),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: _isProcessing ? null : _deleteTestStamp,
            icon: const Icon(Icons.delete),
            label: const Text('テストデータ削除'),
          ),

          const SizedBox(height: 24),

          if (_isProcessing) const Center(child: CircularProgressIndicator()),

          if (_message.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(_message),
              ),
            ),

          const SizedBox(height: 24),

          const Text(
            'テストデータ情報',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          const SizedBox(height: 8),

          const Text(
            'スポットID：9999\n'
            'スポット名：テスト観光スポット\n'
            '写真：自動生成PNG\n'
            'スタンプ：丸型PNG\n'
            '保存先：SQLite',
          ),
        ],
      ),
    );
  }
}

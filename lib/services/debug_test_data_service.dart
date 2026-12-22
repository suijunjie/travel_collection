import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class DebugTestDataService {
  static const int testSpotId = 9999;

  Future<Directory> _getDirectory() async {
    final base = await getApplicationDocumentsDirectory();

    final directory = Directory('${base.path}/debug_test_data');

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    return directory;
  }

  // テスト写真画像を作成
  Future<String> createTestPhoto() async {
    final directory = await _getDirectory();

    final path = '${directory.path}/test_photo.png';

    await _createImage(
      path: path,
      width: 600,
      height: 400,
      color: Colors.lightBlue.shade200,
      text: 'TEST PHOTO',
    );

    return path;
  }

  // テスト用丸型スタンプ画像を作成
  Future<String> createTestStampImage() async {
    final directory = await _getDirectory();

    final path = '${directory.path}/test_stamp.png';

    await _createImage(
      path: path,
      width: 300,
      height: 300,
      color: Colors.red.shade300,
      text: 'TEST',
      circle: true,
    );

    return path;
  }

  Future<void> _createImage({
    required String path,
    required int width,
    required int height,
    required Color color,
    required String text,
    bool circle = false,
  }) async {
    final recorder = ui.PictureRecorder();

    final canvas = Canvas(recorder);

    final size = Size(width.toDouble(), height.toDouble());

    if (circle) {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.width * 0.48,
        Paint()..color = color,
      );

      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.width * 0.43,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8,
      );
    } else {
      canvas.drawRect(Offset.zero & size, Paint()..color = color);

      // 簡単な風景
      final mountain = Path()
        ..moveTo(0, size.height)
        ..lineTo(size.width * 0.35, size.height * 0.25)
        ..lineTo(size.width * 0.7, size.height)
        ..close();

      canvas.drawPath(mountain, Paint()..color = Colors.green.shade600);
    }

    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontSize: circle ? 44 : 48,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );

    final picture = recorder.endRecording();

    final image = await picture.toImage(width, height);

    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);

      if (bytes == null) {
        throw StateError('画像生成に失敗しました');
      }

      await File(path).writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    } finally {
      image.dispose();
      picture.dispose();
    }
  }

  // テスト画像削除
  Future<void> deleteTestImages() async {
    if (!kDebugMode) return;

    final directory = await _getDirectory();

    for (final name in ['test_photo.png', 'test_stamp.png']) {
      final file = File('${directory.path}/$name');

      if (await file.exists()) {
        await file.delete();
      }
    }
  }
}

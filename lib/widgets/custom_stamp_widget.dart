import 'dart:io';

import 'package:flutter/material.dart';

class CustomStampWidget extends StatelessWidget {
  const CustomStampWidget({
    super.key,
    required this.spotName,
    required this.category,
    required this.photoPath,
    required this.date,
  });

  final String spotName;

  final String category;

  final String photoPath;

  final DateTime date;

  Color get stampColor {
    switch (category) {
      case '寺社':
        return const Color(0xFFC62828);

      case '城':
        return const Color(0xFF1565C0);

      case '温泉':
        return const Color(0xFF2E7D32);

      case '美術館':
        return const Color(0xFF7B1FA2);

      default:
        return const Color(0xFFEF6C00);
    }
  }

  IconData get categoryIcon {
    switch (category) {
      case '寺社':
        return Icons.temple_buddhist;

      case '城':
        return Icons.fort;

      case '温泉':
        return Icons.hot_tub;

      case '美術館':
        return Icons.museum;

      default:
        return Icons.place;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = stampColor;

    final dateText =
        '${date.year}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.day.toString().padLeft(2, '0')}';

    return SizedBox(
      width: 320,
      height: 320,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.file(File(photoPath), fit: BoxFit.cover),

          Container(color: Colors.black.withValues(alpha: 0.15)),

          Center(
            child: Transform.rotate(
              angle: -0.15,
              child: Container(
                width: 210,
                height: 210,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.76),
                  border: Border.all(color: color, width: 7),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(categoryIcon, size: 43, color: color),

                      const SizedBox(height: 6),

                      Text(
                        spotName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        'VISITED',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        dateText,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

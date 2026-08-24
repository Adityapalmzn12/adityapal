import 'dart:math' as math;
import 'package:flutter/material.dart';

class GridPainter extends CustomPainter {
  final double animationValue;
  final Offset offset;
  final double gridSize;
  final Color color;
  final bool reducedMotion;

  GridPainter({
    required this.animationValue,
    required this.offset,
    this.gridSize = 60,
    this.color = const Color(0xFF1E293B),
    this.reducedMotion = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..strokeWidth = 0.5;

    final dotPaint = Paint()..color = color.withValues(alpha: 0.5);

    final offsetX = reducedMotion ? 0.0 : offset.dx;
    final offsetY = reducedMotion ? 0.0 : offset.dy;

    for (double x = offsetX % gridSize; x < size.width; x += gridSize) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = offsetY % gridSize; y < size.height; y += gridSize) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    for (double x = offsetX % gridSize; x < size.width; x += gridSize) {
      for (double y = offsetY % gridSize; y < size.height; y += gridSize) {
        double opacity = 0.3;
        if (!reducedMotion) {
          final wave = math.sin(
            (x + y) * 0.01 + animationValue * math.pi * 2,
          );
          opacity = 0.3 + wave * 0.2;
        }
        
        canvas.drawCircle(
          Offset(x, y),
          1.5,
          dotPaint..color = color.withValues(alpha: opacity),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.offset != offset;
  }
}

class RadialGradientPainter extends CustomPainter {
  final List<Color> colors;
  final Offset center;
  final double radius;
  final double animationValue;
  final bool reducedMotion;

  RadialGradientPainter({
    required this.colors,
    required this.center,
    required this.radius,
    required this.animationValue,
    this.reducedMotion = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final animatedCenter = reducedMotion
        ? center
        : Offset(
            center.dx + math.sin(animationValue * math.pi * 2) * 20,
            center.dy + math.cos(animationValue * math.pi * 2) * 20,
          );

    final paint = Paint()
      ..shader = RadialGradient(
        colors: colors,
        stops: const [0.0, 0.5, 1.0],
      ).createShader(
        Rect.fromCircle(center: animatedCenter, radius: radius),
      );

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant RadialGradientPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.center != center;
  }
}

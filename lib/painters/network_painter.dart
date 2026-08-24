import 'dart:math' as math;
import 'package:flutter/material.dart';

class Particle {
  double x;
  double y;
  double vx;
  double vy;
  double radius;
  double opacity;
  Color color;
  double pulsePhase;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.radius,
    required this.opacity,
    required this.color,
    required this.pulsePhase,
  });
}

class DataPacket {
  double progress;
  int fromIndex;
  int toIndex;
  double speed;
  Color color;

  DataPacket({
    required this.progress,
    required this.fromIndex,
    required this.toIndex,
    required this.speed,
    required this.color,
  });
}

class NetworkPainter extends CustomPainter {
  final List<Particle> particles;
  final List<DataPacket> dataPackets;
  final double animationValue;
  final Offset mousePosition;
  final double mouseInfluence;
  final double connectionDistance;
  final bool reducedMotion;

  NetworkPainter({
    required this.particles,
    required this.dataPackets,
    required this.animationValue,
    required this.mousePosition,
    this.mouseInfluence = 50,
    this.connectionDistance = 150,
    this.reducedMotion = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (reducedMotion) {
      _paintStaticNetwork(canvas, size);
      return;
    }

    _paintConnections(canvas, size);
    _paintDataPackets(canvas, size);
    _paintParticles(canvas, size);
    _paintGlowNodes(canvas, size);
  }

  void _paintStaticNetwork(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6366F1).withValues(alpha: 0.1)
      ..strokeWidth = 1;

    for (int i = 0; i < particles.length; i++) {
      for (int j = i + 1; j < particles.length; j++) {
        final p1 = particles[i];
        final p2 = particles[j];
        final dx = p2.x - p1.x;
        final dy = p2.y - p1.y;
        final distance = math.sqrt(dx * dx + dy * dy);

        if (distance < connectionDistance) {
          canvas.drawLine(
            Offset(p1.x, p1.y),
            Offset(p2.x, p2.y),
            paint,
          );
        }
      }
    }

    final particlePaint = Paint()..color = const Color(0xFF6366F1).withValues(alpha: 0.3);
    for (final p in particles) {
      canvas.drawCircle(Offset(p.x, p.y), p.radius, particlePaint);
    }
  }

  void _paintConnections(Canvas canvas, Size size) {
    for (int i = 0; i < particles.length; i++) {
      for (int j = i + 1; j < particles.length; j++) {
        final p1 = particles[i];
        final p2 = particles[j];
        final dx = p2.x - p1.x;
        final dy = p2.y - p1.y;
        final distance = math.sqrt(dx * dx + dy * dy);

        if (distance < connectionDistance) {
          final opacity = (1 - distance / connectionDistance) * 0.3;
          final paint = Paint()
            ..shader = LinearGradient(
              colors: [
                p1.color.withValues(alpha: opacity),
                p2.color.withValues(alpha: opacity),
              ],
            ).createShader(Rect.fromPoints(
              Offset(p1.x, p1.y),
              Offset(p2.x, p2.y),
            ))
            ..strokeWidth = 1;

          canvas.drawLine(
            Offset(p1.x, p1.y),
            Offset(p2.x, p2.y),
            paint,
          );
        }
      }
    }

    if (mousePosition != Offset.zero) {
      for (final p in particles) {
        final dx = mousePosition.dx - p.x;
        final dy = mousePosition.dy - p.y;
        final distance = math.sqrt(dx * dx + dy * dy);

        if (distance < connectionDistance * 1.5) {
          final opacity = (1 - distance / (connectionDistance * 1.5)) * 0.5;
          final paint = Paint()
            ..color = const Color(0xFF8B5CF6).withValues(alpha: opacity)
            ..strokeWidth = 1.5;

          canvas.drawLine(
            Offset(p.x, p.y),
            mousePosition,
            paint,
          );
        }
      }
    }
  }

  void _paintDataPackets(Canvas canvas, Size size) {
    for (final packet in dataPackets) {
      if (packet.fromIndex >= particles.length || packet.toIndex >= particles.length) {
        continue;
      }
      
      final from = particles[packet.fromIndex];
      final to = particles[packet.toIndex];
      
      final x = from.x + (to.x - from.x) * packet.progress;
      final y = from.y + (to.y - from.y) * packet.progress;
      
      final glowPaint = Paint()
        ..color = packet.color.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(Offset(x, y), 6, glowPaint);

      final paint = Paint()..color = packet.color;
      canvas.drawCircle(Offset(x, y), 3, paint);
    }
  }

  void _paintParticles(Canvas canvas, Size size) {
    for (final p in particles) {
      final pulseScale = 1 + 0.2 * math.sin(animationValue * 2 * math.pi + p.pulsePhase);
      final radius = p.radius * pulseScale;

      final glowPaint = Paint()
        ..color = p.color.withValues(alpha: p.opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      canvas.drawCircle(Offset(p.x, p.y), radius * 2, glowPaint);

      final paint = Paint()..color = p.color.withValues(alpha: p.opacity);
      canvas.drawCircle(Offset(p.x, p.y), radius, paint);
    }
  }

  void _paintGlowNodes(Canvas canvas, Size size) {
    final nodePositions = [
      Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.25),
      Offset(size.width * 0.5, size.height * 0.7),
      Offset(size.width * 0.15, size.height * 0.75),
      Offset(size.width * 0.85, size.height * 0.65),
    ];

    final colors = [
      const Color(0xFF6366F1),
      const Color(0xFF8B5CF6),
      const Color(0xFFEC4899),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
    ];

    for (int i = 0; i < nodePositions.length; i++) {
      final pos = nodePositions[i];
      final color = colors[i % colors.length];
      final pulse = 1 + 0.3 * math.sin(animationValue * 2 * math.pi + i * 0.5);

      final outerGlow = Paint()
        ..color = color.withValues(alpha: 0.1 * pulse)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40);
      canvas.drawCircle(pos, 60 * pulse, outerGlow);

      final innerGlow = Paint()
        ..color = color.withValues(alpha: 0.2 * pulse)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);
      canvas.drawCircle(pos, 30 * pulse, innerGlow);

      final corePaint = Paint()..color = color.withValues(alpha: 0.5);
      canvas.drawCircle(pos, 4, corePaint);
    }
  }

  @override
  bool shouldRepaint(covariant NetworkPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.mousePosition != mousePosition;
  }
}

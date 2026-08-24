import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../painters/network_painter.dart';
import '../painters/grid_painter.dart';
import '../core/theme.dart';

class AnimatedBackground extends StatefulWidget {
  final Offset mousePosition;
  final bool reducedMotion;
  final bool isDark;

  const AnimatedBackground({
    super.key,
    required this.mousePosition,
    this.reducedMotion = false,
    this.isDark = true,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _networkController;
  late AnimationController _gridController;
  late AnimationController _gradientController;
  
  final List<Particle> _particles = [];
  final List<DataPacket> _dataPackets = [];
  final math.Random _random = math.Random();
  
  Size _size = Size.zero;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    
    _networkController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    );

    _gridController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );

    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    );

    if (!widget.reducedMotion) {
      _networkController.repeat();
      _gridController.repeat();
      _gradientController.repeat();
    }
  }

  void _initializeParticles(Size size) {
    if (_initialized && _size == size) return;
    
    _size = size;
    _initialized = true;
    _particles.clear();
    _dataPackets.clear();

    final particleCount = widget.reducedMotion ? 30 : 80;
    final colors = [
      AppTheme.primary,
      AppTheme.secondary,
      AppTheme.accent,
      AppTheme.success,
    ];

    for (int i = 0; i < particleCount; i++) {
      _particles.add(Particle(
        x: _random.nextDouble() * size.width,
        y: _random.nextDouble() * size.height,
        vx: (_random.nextDouble() - 0.5) * 0.5,
        vy: (_random.nextDouble() - 0.5) * 0.5,
        radius: 2 + _random.nextDouble() * 3,
        opacity: 0.3 + _random.nextDouble() * 0.4,
        color: colors[_random.nextInt(colors.length)],
        pulsePhase: _random.nextDouble() * math.pi * 2,
      ));
    }

    for (int i = 0; i < 10; i++) {
      _createDataPacket();
    }
  }

  void _createDataPacket() {
    if (_particles.length < 2) return;
    
    final fromIndex = _random.nextInt(_particles.length);
    int toIndex;
    do {
      toIndex = _random.nextInt(_particles.length);
    } while (toIndex == fromIndex);

    final colors = [
      AppTheme.primary,
      AppTheme.secondary,
      AppTheme.accent,
    ];

    _dataPackets.add(DataPacket(
      progress: _random.nextDouble(),
      fromIndex: fromIndex,
      toIndex: toIndex,
      speed: 0.002 + _random.nextDouble() * 0.003,
      color: colors[_random.nextInt(colors.length)],
    ));
  }

  void _updateParticles() {
    if (widget.reducedMotion) return;

    for (final p in _particles) {
      p.x += p.vx;
      p.y += p.vy;

      if (p.x < 0 || p.x > _size.width) p.vx *= -1;
      if (p.y < 0 || p.y > _size.height) p.vy *= -1;

      if (widget.mousePosition != Offset.zero) {
        final dx = widget.mousePosition.dx - p.x;
        final dy = widget.mousePosition.dy - p.y;
        final distance = math.sqrt(dx * dx + dy * dy);
        
        if (distance < 150 && distance > 0) {
          final force = (150 - distance) / 150 * 0.02;
          p.vx -= dx / distance * force;
          p.vy -= dy / distance * force;
        }
      }

      p.vx *= 0.99;
      p.vy *= 0.99;
    }

    for (int i = _dataPackets.length - 1; i >= 0; i--) {
      _dataPackets[i].progress += _dataPackets[i].speed;
      if (_dataPackets[i].progress >= 1) {
        _dataPackets.removeAt(i);
        _createDataPacket();
      }
    }
  }

  @override
  void dispose() {
    _networkController.dispose();
    _gridController.dispose();
    _gradientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        _initializeParticles(size);
        
        return RepaintBoundary(
          child: Stack(
            children: [
              Container(color: AppTheme.background),

              AnimatedBuilder(
                animation: _gradientController,
                builder: (context, child) {
                  return CustomPaint(
                    size: size,
                    painter: RadialGradientPainter(
                      colors: [
                        AppTheme.primary.withValues(alpha: 0.15),
                        AppTheme.secondary.withValues(alpha: 0.08),
                        Colors.transparent,
                      ],
                      center: Offset(
                        size.width * 0.3 + widget.mousePosition.dx * 0.02,
                        size.height * 0.3 + widget.mousePosition.dy * 0.02,
                      ),
                      radius: size.width * 0.8,
                      animationValue: _gradientController.value,
                      reducedMotion: widget.reducedMotion,
                    ),
                  );
                },
              ),

              if (widget.isDark)
                AnimatedBuilder(
                  animation: _gridController,
                  builder: (context, child) {
                    return CustomPaint(
                      size: size,
                      painter: GridPainter(
                        animationValue: _gridController.value,
                        offset: Offset(
                          widget.mousePosition.dx * 0.02,
                          widget.mousePosition.dy * 0.02,
                        ),
                        reducedMotion: widget.reducedMotion,
                      ),
                    );
                  },
                ),

              AnimatedBuilder(
                animation: _networkController,
                builder: (context, child) {
                  _updateParticles();
                  return CustomPaint(
                    size: size,
                    painter: NetworkPainter(
                      particles: _particles,
                      dataPackets: _dataPackets,
                      animationValue: _networkController.value,
                      mousePosition: widget.mousePosition,
                      reducedMotion: widget.reducedMotion,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

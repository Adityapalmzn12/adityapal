import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';

class AiCapabilitiesSection extends StatefulWidget {
  final GlobalKey sectionKey;
  final Offset mousePosition;

  const AiCapabilitiesSection({
    super.key,
    required this.sectionKey,
    required this.mousePosition,
  });

  @override
  State<AiCapabilitiesSection> createState() => _AiCapabilitiesSectionState();
}

class _AiCapabilitiesSectionState extends State<AiCapabilitiesSection>
    with TickerProviderStateMixin {
  late AnimationController _neuralController;
  late AnimationController _pulseController;
  late AnimationController _orbitController;
  int? _hoveredCapability;

  final List<Map<String, dynamic>> _capabilities = [
    {
      'icon': '🧠',
      'title': 'Agentic AI Systems',
      'description': 'Building autonomous AI agents that reason, plan, and execute complex tasks',
      'color': const Color(0xFF8B5CF6),
    },
    {
      'icon': '⚡',
      'title': 'Real-Time ML',
      'description': 'Low-latency inference pipelines for production systems at scale',
      'color': const Color(0xFFF59E0B),
    },
    {
      'icon': '🔗',
      'title': 'LLM Integration',
      'description': 'RAG systems, fine-tuning, and prompt engineering for enterprise apps',
      'color': const Color(0xFF10B981),
    },
    {
      'icon': '🛡️',
      'title': 'AI Safety',
      'description': 'Human-in-the-loop validation and guardrails for safe AI deployment',
      'color': const Color(0xFF3B82F6),
    },
    {
      'icon': '🔄',
      'title': 'MLOps Pipeline',
      'description': 'End-to-end ML workflows from training to deployment and monitoring',
      'color': const Color(0xFFEC4899),
    },
    {
      'icon': '📊',
      'title': 'AI Analytics',
      'description': 'Intelligent dashboards with predictive insights and anomaly detection',
      'color': const Color(0xFF06B6D4),
    },
  ];

  @override
  void initState() {
    super.initState();
    _neuralController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _neuralController.dispose();
    _pulseController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: Column(
        children: [
          ScrollReveal(
            child: _buildHeader(isMobile),
          ),
          SizedBox(height: isMobile ? 32 : 48),
          isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.secondary,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.secondary.withValues(alpha: 0.5 + _pulseController.value * 0.3),
                        blurRadius: 12 + _pulseController.value * 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(width: 16),
            Text(
              'AI CAPABILITIES',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.textMuted,
                    letterSpacing: 4,
                  ),
            ),
            const SizedBox(width: 16),
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.secondary,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.secondary.withValues(alpha: 0.5 + _pulseController.value * 0.3),
                        blurRadius: 12 + _pulseController.value * 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [AppTheme.primary, AppTheme.secondary, AppTheme.accent],
          ).createShader(bounds),
          child: Text(
            'Powering the Future',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Building intelligent systems that think, learn, and adapt',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.textSecondary,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return SizedBox(
      height: 500,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _neuralController,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(500, 500),
                painter: NeuralNetworkPainter(
                  animationValue: _neuralController.value,
                  mousePosition: widget.mousePosition,
                  hoveredIndex: _hoveredCapability,
                ),
              );
            },
          ),
          _buildCenterBrain(),
          ..._buildOrbitingCapabilities(),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _neuralController,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(200, 200),
                    painter: NeuralNetworkPainter(
                      animationValue: _neuralController.value,
                      mousePosition: Offset.zero,
                      hoveredIndex: null,
                      scale: 0.4,
                    ),
                  );
                },
              ),
              _buildCenterBrain(scale: 0.7),
            ],
          ),
        ),
        const SizedBox(height: 32),
        ..._capabilities.asMap().entries.map((entry) {
          return ScrollReveal(
            delay: Duration(milliseconds: 100 * entry.key),
            child: _buildMobileCapabilityCard(entry.value, entry.key),
          );
        }),
      ],
    );
  }

  Widget _buildCenterBrain({double scale = 1.0}) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final glowIntensity = 0.3 + _pulseController.value * 0.2;
        return Container(
          width: 120 * scale,
          height: 120 * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppTheme.secondary.withValues(alpha: 0.3),
                AppTheme.primary.withValues(alpha: 0.1),
                Colors.transparent,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.secondary.withValues(alpha: glowIntensity),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 80 * scale,
              height: 80 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.primary, AppTheme.secondary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '🧠',
                  style: TextStyle(fontSize: 36 * scale),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildOrbitingCapabilities() {
    return _capabilities.asMap().entries.map((entry) {
      final index = entry.key;
      final capability = entry.value;
      final angle = (index / _capabilities.length) * 2 * math.pi;
      final radius = 200.0;

      return AnimatedBuilder(
        animation: _orbitController,
        builder: (context, child) {
          final currentAngle = angle + _orbitController.value * 2 * math.pi * 0.1;
          final x = math.cos(currentAngle) * radius;
          final y = math.sin(currentAngle) * radius * 0.6;

          return Transform.translate(
            offset: Offset(x, y),
            child: _buildCapabilityNode(capability, index),
          );
        },
      );
    }).toList();
  }

  Widget _buildCapabilityNode(Map<String, dynamic> capability, int index) {
    final isHovered = _hoveredCapability == index;
    final color = capability['color'] as Color;

    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredCapability = index),
      onExit: (_) => setState(() => _hoveredCapability = null),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(isHovered ? 1.15 : 1.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.surface,
                    border: Border.all(
                      color: isHovered ? color : color.withValues(alpha: 0.5),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: isHovered ? 0.5 : 0.2),
                        blurRadius: isHovered ? 20 : 10,
                        spreadRadius: isHovered ? 4 : 0,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      capability['icon'] as String,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                );
              },
            ),
            if (isHovered) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.2),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      capability['title'] as String,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 150,
                      child: Text(
                        capability['description'] as String,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMobileCapabilityCard(Map<String, dynamic> capability, int index) {
    final color = capability['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.1),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Center(
              child: Text(
                capability['icon'] as String,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  capability['title'] as String,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  capability['description'] as String,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NeuralNetworkPainter extends CustomPainter {
  final double animationValue;
  final Offset mousePosition;
  final int? hoveredIndex;
  final double scale;

  NeuralNetworkPainter({
    required this.animationValue,
    required this.mousePosition,
    this.hoveredIndex,
    this.scale = 1.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final random = math.Random(42);

    final nodes = <Offset>[];
    final nodeCount = 30;
    for (int i = 0; i < nodeCount; i++) {
      final angle = (i / nodeCount) * 2 * math.pi + animationValue * 0.5;
      final radius = 80 + random.nextDouble() * 120;
      final wobble = math.sin(animationValue * 2 * math.pi + i) * 10;
      nodes.add(Offset(
        center.dx + math.cos(angle) * (radius + wobble) * scale,
        center.dy + math.sin(angle) * (radius + wobble) * 0.6 * scale,
      ));
    }

    final connectionPaint = Paint()
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        final distance = (nodes[i] - nodes[j]).distance;
        if (distance < 150 * scale) {
          final alpha = (1 - distance / (150 * scale)) * 0.3;
          final progress = (animationValue + i * 0.1) % 1.0;
          
          connectionPaint.shader = LinearGradient(
            colors: [
              AppTheme.primary.withValues(alpha: alpha * progress),
              AppTheme.secondary.withValues(alpha: alpha * (1 - progress)),
            ],
          ).createShader(Rect.fromPoints(nodes[i], nodes[j]));

          canvas.drawLine(nodes[i], nodes[j], connectionPaint);
        }
      }
    }

    final nodePaint = Paint();
    for (int i = 0; i < nodes.length; i++) {
      final pulse = math.sin(animationValue * 2 * math.pi + i * 0.5) * 0.5 + 0.5;
      final nodeRadius = (2 + random.nextDouble() * 2) * scale;

      nodePaint.shader = RadialGradient(
        colors: [
          AppTheme.primary.withValues(alpha: 0.8 * pulse),
          AppTheme.secondary.withValues(alpha: 0.3 * pulse),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: nodes[i], radius: nodeRadius * 3));

      canvas.drawCircle(nodes[i], nodeRadius * 3, nodePaint);
      canvas.drawCircle(
        nodes[i],
        nodeRadius,
        Paint()..color = AppTheme.primary.withValues(alpha: 0.5 + pulse * 0.5),
      );
    }

    for (int i = 0; i < 5; i++) {
      final progress = (animationValue * 2 + i * 0.2) % 1.0;
      final fromIndex = (i * 7) % nodes.length;
      final toIndex = ((i * 7) + 5) % nodes.length;
      
      final position = Offset.lerp(nodes[fromIndex], nodes[toIndex], progress)!;
      
      final packetPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            AppTheme.accent,
            AppTheme.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: position, radius: 8 * scale));

      canvas.drawCircle(position, 4 * scale, packetPaint);
      canvas.drawCircle(
        position,
        2 * scale,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(covariant NeuralNetworkPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.hoveredIndex != hoveredIndex;
  }
}

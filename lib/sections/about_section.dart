import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/animated_card.dart';
import '../animations/text_animations.dart';

class AboutSection extends StatefulWidget {
  final GlobalKey sectionKey;

  const AboutSection({
    super.key,
    required this.sectionKey,
  });

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: _buildContent(),
        ),
        const SizedBox(width: 64),
        Expanded(
          flex: 4,
          child: _buildVisualElement(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildContent(),
        const SizedBox(height: 48),
        _buildVisualElement(),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          child: const SectionTitle(
            title: 'ABOUT',
            subtitle: 'Building systems that matter',
          ),
        ),
        ScrollReveal(
          delay: const Duration(milliseconds: 200),
          child: Text(
            'I\'m a Senior Software Engineer with 7+ years of experience '
            'building production systems that scale to millions of users.',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
          ),
        ),
        const SizedBox(height: 24),
        ScrollReveal(
          delay: const Duration(milliseconds: 300),
          child: Text(
            'My journey spans mobile engineering excellence with Flutter, '
            'real-time system architecture, and now pioneering AI-powered '
            'development workflows. I specialize in creating autonomous '
            'engineering systems with human-in-the-loop validation.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 24),
        ScrollReveal(
          delay: const Duration(milliseconds: 400),
          child: Text(
            'Currently building the future of software development at Yaama, '
            'where AI agents collaborate with humans to ship better software '
            'faster.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 40),
        ScrollReveal(
          delay: const Duration(milliseconds: 500),
          child: _buildKeyPoints(),
        ),
      ],
    );
  }

  Widget _buildKeyPoints() {
    final points = [
      {
        'icon': Icons.smartphone,
        'title': 'Mobile Excellence',
        'description': 'Flutter apps serving 1M+ users',
      },
      {
        'icon': Icons.psychology,
        'title': 'AI Systems',
        'description': 'Autonomous engineering workflows',
      },
      {
        'icon': Icons.architecture,
        'title': 'System Design',
        'description': 'Scalable real-time architectures',
      },
    ];

    return Column(
      children: points.map((point) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primary.withValues(alpha: 0.2),
                      AppTheme.secondary.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  point['icon'] as IconData,
                  color: AppTheme.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      point['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      point['description'] as String,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVisualElement() {
    return ScrollReveal(
      delay: const Duration(milliseconds: 300),
      direction: RevealDirection.left,
      child: _ArchitectureDiagram(),
    );
  }
}

class _ArchitectureDiagram extends StatefulWidget {
  @override
  State<_ArchitectureDiagram> createState() => _ArchitectureDiagramState();
}

class _ArchitectureDiagramState extends State<_ArchitectureDiagram>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int? _hoveredNode;

  final List<Map<String, dynamic>> _nodes = [
    {'label': 'Flutter', 'x': 0.5, 'y': 0.15, 'color': AppTheme.primary},
    {'label': 'AI', 'x': 0.2, 'y': 0.4, 'color': AppTheme.secondary},
    {'label': 'Real-Time', 'x': 0.8, 'y': 0.4, 'color': AppTheme.accent},
    {'label': 'Systems', 'x': 0.35, 'y': 0.7, 'color': AppTheme.success},
    {'label': 'Scale', 'x': 0.65, 'y': 0.7, 'color': AppTheme.warning},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _ArchitecturePainter(
              nodes: _nodes,
              animationValue: _controller.value,
              hoveredNode: _hoveredNode,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: _nodes.asMap().entries.map((entry) {
                    final index = entry.key;
                    final node = entry.value;
                    final x = node['x'] as double;
                    final y = node['y'] as double;

                    return Positioned(
                      left: x * constraints.maxWidth - 40,
                      top: y * constraints.maxHeight - 20,
                      child: MouseRegion(
                        onEnter: (_) => setState(() => _hoveredNode = index),
                        onExit: (_) => setState(() => _hoveredNode = null),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _hoveredNode == index
                                ? (node['color'] as Color).withValues(alpha: 0.2)
                                : AppTheme.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _hoveredNode == index
                                  ? node['color'] as Color
                                  : AppTheme.border,
                              width: _hoveredNode == index ? 2 : 1,
                            ),
                            boxShadow: _hoveredNode == index
                                ? [
                                    BoxShadow(
                                      color: (node['color'] as Color)
                                          .withValues(alpha: 0.3),
                                      blurRadius: 16,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Text(
                            node['label'] as String,
                            style:
                                Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: _hoveredNode == index
                                          ? node['color'] as Color
                                          : AppTheme.textSecondary,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ArchitecturePainter extends CustomPainter {
  final List<Map<String, dynamic>> nodes;
  final double animationValue;
  final int? hoveredNode;

  _ArchitecturePainter({
    required this.nodes,
    required this.animationValue,
    this.hoveredNode,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final connections = [
      [0, 1],
      [0, 2],
      [1, 3],
      [2, 4],
      [3, 4],
      [1, 2],
    ];

    for (final conn in connections) {
      final from = nodes[conn[0]];
      final to = nodes[conn[1]];
      final isHighlighted = hoveredNode == conn[0] || hoveredNode == conn[1];

      final paint = Paint()
        ..color = isHighlighted
            ? AppTheme.primary.withValues(alpha: 0.5)
            : AppTheme.border.withValues(alpha: 0.5)
        ..strokeWidth = isHighlighted ? 2 : 1;

      final fromOffset = Offset(
        (from['x'] as double) * size.width,
        (from['y'] as double) * size.height,
      );
      final toOffset = Offset(
        (to['x'] as double) * size.width,
        (to['y'] as double) * size.height,
      );

      canvas.drawLine(fromOffset, toOffset, paint);

      if (!isHighlighted) {
        final progress =
            (animationValue + connections.indexOf(conn) * 0.15) % 1.0;
        final packetPos = Offset(
          fromOffset.dx + (toOffset.dx - fromOffset.dx) * progress,
          fromOffset.dy + (toOffset.dy - fromOffset.dy) * progress,
        );

        final packetPaint = Paint()
          ..color = AppTheme.primary.withValues(alpha: 0.6);
        canvas.drawCircle(packetPos, 3, packetPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ArchitecturePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.hoveredNode != hoveredNode;
  }
}

import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/animated_card.dart';

class AiSdlcSection extends StatefulWidget {
  final GlobalKey sectionKey;
  final Offset mousePosition;

  const AiSdlcSection({
    super.key,
    required this.sectionKey,
    required this.mousePosition,
  });

  @override
  State<AiSdlcSection> createState() => _AiSdlcSectionState();
}

class _AiSdlcSectionState extends State<AiSdlcSection>
    with TickerProviderStateMixin {
  late AnimationController _flowController;
  late AnimationController _pulseController;
  int? _hoveredAgentIndex;

  @override
  void initState() {
    super.initState();
    _flowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _flowController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      backgroundGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppTheme.background,
          AppTheme.primary.withValues(alpha: 0.03),
          AppTheme.background,
        ],
      ),
      child: Column(
        children: [
          ScrollReveal(
            child: const SectionTitle(
              title: 'AI-SDLC',
              subtitle: 'Autonomous engineering with humans in control',
            ),
          ),
          const SizedBox(height: 48),
          ScrollReveal(
            delay: const Duration(milliseconds: 200),
            child: isMobile
                ? _buildMobileAgentFlow()
                : _buildDesktopAgentFlow(),
          ),
          const SizedBox(height: 64),
          ScrollReveal(
            delay: const Duration(milliseconds: 400),
            child: _buildHitlVisualization(isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopAgentFlow() {
    return SizedBox(
      height: 580,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final agents = [
            {'index': -1, 'icon': '📝', 'name': 'REQUIREMENTS', 'description': null, 'color': AppTheme.textMuted, 'top': 20.0, 'left': null, 'right': null, 'center': true, 'isInput': true, 'isHuman': false},
            {'index': 0, 'icon': '🎯', 'name': 'Success Criteria', 'description': 'Defines measurable success criteria', 'color': const Color(0xFF8B5CF6), 'top': 100.0, 'left': constraints.maxWidth * 0.15, 'right': null, 'center': false, 'isInput': false, 'isHuman': false},
            {'index': 1, 'icon': '🗺️', 'name': 'Planning Agent', 'description': 'Decomposes tasks into steps', 'color': const Color(0xFFEC4899), 'top': 100.0, 'left': null, 'right': constraints.maxWidth * 0.15, 'center': false, 'isInput': false, 'isHuman': false},
            {'index': 2, 'icon': '⚡', 'name': 'Execution Agent', 'description': 'Generates code and implements', 'color': const Color(0xFFF59E0B), 'top': 280.0, 'left': constraints.maxWidth * 0.15, 'right': null, 'center': false, 'isInput': false, 'isHuman': false},
            {'index': 3, 'icon': '✅', 'name': 'Validation Agent', 'description': 'Reviews and tests code', 'color': const Color(0xFF10B981), 'top': 280.0, 'left': null, 'right': constraints.maxWidth * 0.15, 'center': false, 'isInput': false, 'isHuman': false},
            {'index': 4, 'icon': '👤', 'name': 'HUMAN APPROVAL', 'description': 'Critical checkpoint for review', 'color': const Color(0xFF3B82F6), 'top': 460.0, 'left': null, 'right': null, 'center': true, 'isInput': false, 'isHuman': true},
          ];

          final sortedAgents = List<Map<String, dynamic>>.from(agents);
          if (_hoveredAgentIndex != null) {
            final hoveredIdx = sortedAgents.indexWhere((a) => a['index'] == _hoveredAgentIndex);
            if (hoveredIdx != -1) {
              final hovered = sortedAgents.removeAt(hoveredIdx);
              sortedAgents.add(hovered);
            }
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              CustomPaint(
                size: Size(constraints.maxWidth, 580),
                painter: AgentFlowPainter(
                  animationValue: _flowController.value,
                  hoveredIndex: _hoveredAgentIndex,
                ),
              ),
              ...sortedAgents.map((agent) {
                final isCenter = agent['center'] as bool;
                if (isCenter) {
                  return Positioned(
                    top: agent['top'] as double,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: _buildAgentNode(
                        index: agent['index'] as int,
                        icon: agent['icon'] as String,
                        name: agent['name'] as String,
                        description: agent['description'] as String?,
                        color: agent['color'] as Color,
                        isInput: agent['isInput'] as bool,
                        isHuman: agent['isHuman'] as bool,
                      ),
                    ),
                  );
                }
                return Positioned(
                  top: agent['top'] as double,
                  left: agent['left'] as double?,
                  right: agent['right'] as double?,
                  child: _buildAgentNode(
                    index: agent['index'] as int,
                    icon: agent['icon'] as String,
                    name: agent['name'] as String,
                    description: agent['description'] as String?,
                    color: agent['color'] as Color,
                    isInput: agent['isInput'] as bool,
                    isHuman: agent['isHuman'] as bool,
                  ),
                );
              }),
              ...List.generate(8, (i) {
                return AnimatedBuilder(
                  animation: _flowController,
                  builder: (context, child) {
                    final progress = (_flowController.value + i * 0.125) % 1.0;
                    final position = _getPacketPosition(
                        progress, constraints.maxWidth, 580);
                    return Positioned(
                      left: position.dx - 6,
                      top: position.dy - 6,
                      child: _buildDataPacket(progress),
                    );
                  },
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMobileAgentFlow() {
    final agents = PortfolioData.aiAgents;

    return Column(
      children: [
        _buildMobileAgentNode(
          icon: '📝',
          name: 'REQUIREMENTS',
          color: AppTheme.textMuted,
          isInput: true,
        ),
        _buildFlowArrow(),
        ...agents.asMap().entries.expand((entry) {
          final index = entry.key;
          final agent = entry.value;
          return [
            _buildMobileAgentNode(
              icon: agent['icon'] as String,
              name: agent['name'] as String,
              description: agent['description'] as String,
              color: Color(agent['color'] as int),
              isHuman: agent['name'] == 'Human Gate',
            ),
            if (index < agents.length - 1) _buildFlowArrow(),
          ];
        }),
        _buildFlowArrow(),
        _buildMobileAgentNode(
          icon: '🚀',
          name: 'PRODUCTION',
          color: AppTheme.success,
          isOutput: true,
        ),
      ],
    );
  }

  Widget _buildAgentNode({
    required int index,
    required String icon,
    required String name,
    String? description,
    required Color color,
    bool isInput = false,
    bool isHuman = false,
    bool isOutput = false,
  }) {
    final isHovered = _hoveredAgentIndex == index;

    Widget card = MouseRegion(
      onEnter: (_) => setState(() => _hoveredAgentIndex = index),
      onExit: (_) => setState(() => _hoveredAgentIndex = null),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final scale = isHovered ? 1.05 : 1.0;
          final glowOpacity = isHuman
              ? 0.3 + _pulseController.value * 0.2
              : (isHovered ? 0.4 : 0.2);

          return Transform.scale(
            scale: scale,
            child: Container(
              width: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isHovered ? color : color.withValues(alpha: 0.3),
                  width: isHuman ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: glowOpacity),
                    blurRadius: isHovered ? 24 : 12,
                    spreadRadius: isHovered ? 2 : 0,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    icon,
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (description != null) {
      return Tooltip(
        message: description,
        preferBelow: false,
        verticalOffset: 90,
        waitDuration: Duration.zero,
        showDuration: const Duration(seconds: 10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.5)),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
            ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: card,
      );
    }

    return card;
  }

  Widget _buildMobileAgentNode({
    required String icon,
    required String name,
    String? description,
    required Color color,
    bool isInput = false,
    bool isHuman = false,
    bool isOutput = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: isHuman ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                if (description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlowArrow() {
    return AnimatedBuilder(
      animation: _flowController,
      builder: (context, child) {
        return Container(
          height: 32,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 2,
                height: 32,
                color: AppTheme.border,
              ),
              Positioned(
                top: _flowController.value * 24,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.secondary],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withValues(alpha: 0.5),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDataPacket(double progress) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.8),
            AppTheme.secondary.withValues(alpha: 0.8),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.6),
            blurRadius: 12,
          ),
        ],
      ),
    );
  }

  Offset _getPacketPosition(double progress, double width, double height) {
    if (progress < 0.2) {
      final t = progress / 0.2;
      return Offset(width / 2, 60 + t * 60);
    } else if (progress < 0.4) {
      final t = (progress - 0.2) / 0.2;
      return Offset(
        width / 2 - t * (width * 0.35 - 90),
        120 + t * 160,
      );
    } else if (progress < 0.6) {
      final t = (progress - 0.4) / 0.2;
      return Offset(
        width * 0.15 + 90 + t * (width * 0.7 - 180),
        280,
      );
    } else if (progress < 0.8) {
      final t = (progress - 0.6) / 0.2;
      return Offset(
        width * 0.85 - 90 - t * (width * 0.35 - 90),
        280 + t * 180,
      );
    } else {
      final t = (progress - 0.8) / 0.2;
      return Offset(width / 2, 460 + t * 60);
    }
  }

  Widget _buildHitlVisualization(bool isMobile) {
    return AnimatedCard(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      borderColor: AppTheme.primary,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.verified_user,
                  color: AppTheme.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Human-in-the-Loop',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    Text(
                      'Critical validation at every stage',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildHitlFlow(isMobile),
        ],
      ),
    );
  }

  Widget _buildHitlFlow(bool isMobile) {
    final steps = [
      {'icon': '🤖', 'label': 'AI Decision', 'color': AppTheme.secondary},
      {'icon': '🔍', 'label': 'Evaluation', 'color': AppTheme.warning},
      {'icon': '👤', 'label': 'Human Review', 'color': AppTheme.primary},
    ];

    final outcomes = [
      {'icon': '✅', 'label': 'Approve', 'action': 'Execute', 'color': AppTheme.success},
      {'icon': '❌', 'label': 'Reject', 'action': 'Replan', 'color': AppTheme.error},
    ];

    if (isMobile) {
      return Column(
        children: [
          ...steps.map((step) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildHitlStep(
                  step['icon'] as String,
                  step['label'] as String,
                  step['color'] as Color,
                ),
              )),
          Row(
            children: outcomes
                .map((outcome) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: _buildHitlOutcome(
                          outcome['icon'] as String,
                          outcome['label'] as String,
                          outcome['action'] as String,
                          outcome['color'] as Color,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...steps.map((step) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: _buildHitlStep(
                step['icon'] as String,
                step['label'] as String,
                step['color'] as Color,
              ),
            )),
        const SizedBox(width: 32),
        Column(
          children: outcomes
              .map((outcome) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: _buildHitlOutcome(
                      outcome['icon'] as String,
                      outcome['label'] as String,
                      outcome['action'] as String,
                      outcome['color'] as Color,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildHitlStep(String icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildHitlOutcome(
      String icon, String label, String action, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Text(
                '→ $action',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AgentFlowPainter extends CustomPainter {
  final double animationValue;
  final int? hoveredIndex;

  AgentFlowPainter({
    required this.animationValue,
    this.hoveredIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.border
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final centerX = size.width / 2;

    canvas.drawLine(
      Offset(centerX, 60),
      Offset(centerX, 100),
      paint,
    );

    canvas.drawLine(
      Offset(centerX, 100),
      Offset(size.width * 0.15 + 90, 120),
      paint,
    );
    canvas.drawLine(
      Offset(centerX, 100),
      Offset(size.width * 0.85 - 90, 120),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 0.15 + 90, 180),
      Offset(size.width * 0.15 + 90, 280),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.85 - 90, 180),
      Offset(size.width * 0.85 - 90, 280),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 0.15 + 90, 360),
      Offset(centerX, 460),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.85 - 90, 360),
      Offset(centerX, 460),
      paint,
    );

    canvas.drawLine(
      Offset(centerX, 520),
      Offset(centerX, 560),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant AgentFlowPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.hoveredIndex != hoveredIndex;
  }
}

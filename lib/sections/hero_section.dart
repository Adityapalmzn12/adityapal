import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/magnetic_button.dart';
import '../widgets/scroll_reveal.dart';
import '../animations/text_animations.dart';

class HeroSection extends StatefulWidget {
  final GlobalKey sectionKey;
  final Offset mousePosition;
  final bool animate;

  const HeroSection({
    super.key,
    required this.sectionKey,
    required this.mousePosition,
    this.animate = true,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;
  late AnimationController _journeyController;
  late AnimationController _pulseController;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _journeyController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animations = List.generate(8, (index) {
      final start = index * 0.1;
      final end = start + 0.3;
      return CurvedAnimation(
        parent: _staggerController,
        curve: Interval(start.clamp(0, 1), end.clamp(0, 1),
            curve: Curves.easeOutCubic),
      );
    });

    if (widget.animate) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _staggerController.forward();
      });
    } else {
      _staggerController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _staggerController.dispose();
    _journeyController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final screenSize = MediaQuery.of(context).size;
    final isSmallHeight = screenSize.height < 800;
    
    final verticalSpacing = isSmallHeight ? 12.0 : (isMobile ? 20.0 : 24.0);
    final largeSpacing = isSmallHeight ? 24.0 : (isMobile ? 32.0 : 48.0);

    return Container(
      key: widget.sectionKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 64,
        vertical: isMobile ? 80 : 100,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: screenSize.height - (isMobile ? 160 : 200)),
        child: isMobile 
          ? _buildMobileContent(verticalSpacing, largeSpacing)
          : _buildDesktopContent(verticalSpacing, largeSpacing),
      ),
    );
  }

  Widget _buildDesktopContent(double verticalSpacing, double largeSpacing) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: _buildJourneyVisualization(),
        ),
        const SizedBox(width: 48),
        Expanded(
          flex: 5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildGreeting(false),
              SizedBox(height: verticalSpacing),
              _buildName(false),
              SizedBox(height: verticalSpacing),
              _buildRole(false),
              SizedBox(height: verticalSpacing * 1.5),
              _buildDescription(false),
              SizedBox(height: largeSpacing),
              _buildSkillTags(false),
              SizedBox(height: largeSpacing),
              _buildMetrics(false),
              SizedBox(height: largeSpacing),
              _buildCTAs(false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileContent(double verticalSpacing, double largeSpacing) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildGreeting(true),
        SizedBox(height: verticalSpacing),
        _buildName(true),
        SizedBox(height: verticalSpacing),
        _buildRole(true),
        SizedBox(height: verticalSpacing * 1.5),
        _buildDescription(true),
        SizedBox(height: largeSpacing),
        _buildSkillTags(true),
        SizedBox(height: largeSpacing),
        _buildMetrics(true),
        SizedBox(height: largeSpacing),
        _buildCTAs(true),
        SizedBox(height: largeSpacing),
        _buildScrollIndicator(),
      ],
    );
  }

  Widget _buildJourneyVisualization() {
    final journeySteps = [
      {'year': '2019', 'title': 'Started Journey', 'icon': '🚀', 'color': const Color(0xFF10B981)},
      {'year': '2020', 'title': 'Mobile Expert', 'icon': '📱', 'color': const Color(0xFF3B82F6)},
      {'year': '2021', 'title': 'Full-Stack Dev', 'icon': '💻', 'color': const Color(0xFF8B5CF6)},
      {'year': '2023', 'title': 'AI Integration', 'icon': '🤖', 'color': const Color(0xFFEC4899)},
      {'year': '2024', 'title': 'AI-SDLC Lead', 'icon': '🧠', 'color': const Color(0xFFF59E0B)},
      {'year': 'Now', 'title': 'Building Future', 'icon': '⚡', 'color': const Color(0xFF06B6D4)},
    ];

    return AnimatedBuilder(
      animation: _journeyController,
      builder: (context, child) {
        return SizedBox(
          height: 450,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(280, 450),
                painter: JourneyPathPainter(
                  animationValue: _journeyController.value,
                  pulseValue: _pulseController.value,
                ),
              ),
              ...journeySteps.asMap().entries.map((entry) {
                final index = entry.key;
                final step = entry.value;
                final yOffset = -180.0 + (index * 72.0);
                final xOffset = index.isEven ? -60.0 : 60.0;
                
                return AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    final isActive = (_journeyController.value * journeySteps.length).floor() >= index;
                    final glowOpacity = isActive ? 0.3 + _pulseController.value * 0.2 : 0.1;
                    
                    return Transform.translate(
                      offset: Offset(xOffset, yOffset),
                      child: _buildJourneyNode(
                        step,
                        isActive,
                        glowOpacity,
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildJourneyNode(Map<String, dynamic> step, bool isActive, double glowOpacity) {
    final color = step['color'] as Color;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.surface,
            border: Border.all(
              color: isActive ? color : color.withValues(alpha: 0.3),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: glowOpacity),
                blurRadius: isActive ? 16 : 8,
                spreadRadius: isActive ? 2 : 0,
              ),
            ],
          ),
          child: Center(
            child: Text(
              step['icon'] as String,
              style: const TextStyle(fontSize: 20),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              step['year'] as String,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
            Text(
              step['title'] as String,
              style: TextStyle(
                color: isActive ? AppTheme.textPrimary : AppTheme.textMuted,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGreeting(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[0],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[0].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[0].value)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.secondary],
                    ),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'HELLO, I\'M',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.primary,
                        letterSpacing: 3,
                      ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildName(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[1],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[1].value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - _animations[1].value)),
            child: ParallaxContainer(
              mousePosition: widget.mousePosition,
              intensity: 10,
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [
                    AppTheme.textPrimary,
                    AppTheme.primary,
                    AppTheme.secondary,
                    AppTheme.textPrimary,
                  ],
                  stops: const [0.0, 0.3, 0.7, 1.0],
                ).createShader(bounds),
                child: Text(
                  PortfolioData.name,
                  style: isMobile
                      ? Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          )
                      : Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                            fontSize: 84,
                          ),
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRole(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[2],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[2].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[2].value)),
            child: Text(
              PortfolioData.role,
              style: isMobile
                  ? Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppTheme.textSecondary,
                      )
                  : Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
              textAlign: isMobile ? TextAlign.center : TextAlign.left,
            ),
          ),
        );
      },
    );
  }

  Widget _buildDescription(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[3],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[3].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[3].value)),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 600),
              child: Text(
                PortfolioData.description,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.8,
                    ),
                textAlign: isMobile ? TextAlign.center : TextAlign.left,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSkillTags(bool isMobile) {
    final tags = ['Flutter', 'AI Systems', 'Real-Time', 'Architecture'];

    return AnimatedBuilder(
      animation: _animations[4],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[4].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[4].value)),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              spacing: 12,
              runSpacing: 12,
              children: tags.asMap().entries.map((entry) {
                final delay = entry.key * 0.1;
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 400 + entry.key * 100),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value * _animations[4].value,
                      child: Transform.translate(
                        offset: Offset(20 * (1 - value), 0),
                        child: _SkillTag(label: entry.value),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMetrics(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[5],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[5].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[5].value)),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              spacing: isMobile ? 24 : 48,
              runSpacing: 24,
              children: PortfolioData.metrics.map((metric) {
                return _MetricItem(
                  value: metric['value'] as String,
                  label: metric['label'] as String,
                  animate: widget.animate,
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCTAs(bool isMobile) {
    return AnimatedBuilder(
      animation: _animations[6],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[6].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animations[6].value)),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              spacing: 16,
              runSpacing: 16,
              children: [
                MagneticButton(
                  onTap: () => _launchUrl(PortfolioData.resumeUrl),
                  cursorLabel: 'resume',
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.description_outlined,
                          size: 18, color: AppTheme.textPrimary),
                      const SizedBox(width: 8),
                      Text(
                        'View Resume',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                ),
                MagneticButton(
                  onTap: () => _launchUrl(PortfolioData.github),
                  outlined: true,
                  primary: false,
                  cursorLabel: 'github',
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FaIcon(FontAwesomeIcons.github,
                          size: 18, color: AppTheme.textPrimary),
                      const SizedBox(width: 8),
                      Text(
                        'GitHub',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                ),
                MagneticButton(
                  onTap: () => _launchUrl(PortfolioData.linkedin),
                  outlined: true,
                  primary: false,
                  cursorLabel: 'linkedin',
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const FaIcon(FontAwesomeIcons.linkedin,
                          size: 18, color: Color(0xFF0A66C2)),
                      const SizedBox(width: 8),
                      Text(
                        'LinkedIn',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildScrollIndicator() {
    return AnimatedBuilder(
      animation: _animations[7],
      builder: (context, child) {
        return Opacity(
          opacity: _animations[7].value,
          child: Center(
            child: Column(
              children: [
                Text(
                  'SCROLL TO EXPLORE',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 2,
                        color: AppTheme.textMuted,
                      ),
                ),
                const SizedBox(height: 8),
                _AnimatedScrollIcon(),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _SkillTag extends StatefulWidget {
  final String label;

  const _SkillTag({required this.label});

  @override
  State<_SkillTag> createState() => _SkillTagState();
}

class _SkillTagState extends State<_SkillTag> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.primary.withValues(alpha: 0.1) : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered ? AppTheme.primary : AppTheme.border,
          ),
        ),
        child: Text(
          widget.label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: _isHovered ? AppTheme.primary : AppTheme.textSecondary,
              ),
        ),
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  final String value;
  final String label;
  final bool animate;

  const _MetricItem({
    required this.value,
    required this.label,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCounter(
          value: value,
          animate: animate,
          delay: const Duration(milliseconds: 1500),
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w700,
                foreground: Paint()
                  ..shader = const LinearGradient(
                    colors: [AppTheme.primary, AppTheme.secondary],
                  ).createShader(const Rect.fromLTWH(0, 0, 100, 50)),
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textMuted,
                letterSpacing: 1,
              ),
        ),
      ],
    );
  }
}

class _AnimatedScrollIcon extends StatefulWidget {
  @override
  State<_AnimatedScrollIcon> createState() => _AnimatedScrollIconState();
}

class _AnimatedScrollIconState extends State<_AnimatedScrollIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 24,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border, width: 2),
          ),
          child: Align(
            alignment: Alignment(0, -1 + _controller.value * 2),
            child: Container(
              width: 4,
              height: 8,
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 1 - _controller.value),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }
}

class JourneyPathPainter extends CustomPainter {
  final double animationValue;
  final double pulseValue;

  JourneyPathPainter({
    required this.animationValue,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final startY = 45.0;
    final endY = size.height - 45.0;
    
    final pathPaint = Paint()
      ..color = AppTheme.border.withValues(alpha: 0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final glowPaint = Paint()
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(centerX, startY);

    final nodePositions = <Offset>[];
    for (int i = 0; i < 6; i++) {
      final y = startY + (i * 72.0);
      final x = i.isEven ? centerX - 35 : centerX + 35;
      nodePositions.add(Offset(x, y));
    }

    for (int i = 0; i < nodePositions.length - 1; i++) {
      final current = nodePositions[i];
      final next = nodePositions[i + 1];
      
      if (i == 0) {
        path.moveTo(current.dx, current.dy);
      }
      
      final controlY = (current.dy + next.dy) / 2;
      path.quadraticBezierTo(
        current.dx, controlY,
        next.dx, next.dy,
      );
    }

    canvas.drawPath(path, pathPaint);

    final progress = animationValue;
    final pathMetrics = path.computeMetrics().first;
    final extractPath = pathMetrics.extractPath(0, pathMetrics.length * progress);
    
    glowPaint.shader = LinearGradient(
      colors: [
        AppTheme.primary.withValues(alpha: 0.8),
        AppTheme.secondary.withValues(alpha: 0.8),
        AppTheme.accent.withValues(alpha: 0.8),
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(extractPath, glowPaint);

    final packetProgress = (animationValue * 3) % 1.0;
    final packetPosition = pathMetrics.getTangentForOffset(pathMetrics.length * packetProgress);
    
    if (packetPosition != null) {
      final packetPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white,
            AppTheme.primary.withValues(alpha: 0.8),
            AppTheme.primary.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: packetPosition.position, radius: 12));

      canvas.drawCircle(packetPosition.position, 8, packetPaint);
      canvas.drawCircle(
        packetPosition.position,
        4,
        Paint()..color = Colors.white,
      );
    }

    for (int i = 0; i < nodePositions.length; i++) {
      final isActive = progress > (i / nodePositions.length);
      if (isActive) {
        final nodePaint = Paint()
          ..shader = RadialGradient(
            colors: [
              AppTheme.primary.withValues(alpha: 0.2 + pulseValue * 0.1),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: nodePositions[i], radius: 30));

        canvas.drawCircle(nodePositions[i], 25 + pulseValue * 5, nodePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant JourneyPathPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.pulseValue != pulseValue;
  }
}

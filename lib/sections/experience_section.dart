import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/animated_card.dart';
import '../animations/text_animations.dart';

class ExperienceSection extends StatefulWidget {
  final GlobalKey sectionKey;

  const ExperienceSection({
    super.key,
    required this.sectionKey,
  });

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection>
    with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _timelineController;
  late Animation<double> _timelineAnimation;

  @override
  void initState() {
    super.initState();
    _timelineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _timelineAnimation = CurvedAnimation(
      parent: _timelineController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _timelineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollReveal(
            child: const SectionTitle(
              title: 'EXPERIENCE',
              subtitle: 'Building production systems at scale',
            ),
          ),
          const SizedBox(height: 32),
          ScrollReveal(
            delay: const Duration(milliseconds: 200),
            child: _buildTimeline(isMobile),
          ),
          const SizedBox(height: 48),
          ScrollReveal(
            delay: const Duration(milliseconds: 400),
            child: _buildExperienceDetail(isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(bool isMobile) {
    final experiences = PortfolioData.experience;

    if (isMobile) {
      return _buildMobileTimeline(experiences);
    }

    return _buildDesktopTimeline(experiences);
  }

  Widget _buildDesktopTimeline(List<Map<String, dynamic>> experiences) {
    return SizedBox(
      height: 120,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          final segmentWidth = totalWidth / (experiences.length);

          return Stack(
            children: [
              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  color: AppTheme.border,
                ),
              ),
              AnimatedBuilder(
                animation: _timelineAnimation,
                builder: (context, child) {
                  return Positioned(
                    top: 40,
                    left: 0,
                    child: Container(
                      height: 2,
                      width: ((_selectedIndex + 1) / experiences.length) *
                          totalWidth *
                          _timelineAnimation.value,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppTheme.primary, AppTheme.secondary],
                        ),
                      ),
                    ),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: experiences.asMap().entries.map((entry) {
                  final index = entry.key;
                  final exp = entry.value;
                  final isSelected = index == _selectedIndex;
                  final isPast = index <= _selectedIndex;

                  return SizedBox(
                    width: segmentWidth,
                    child: _TimelineNode(
                      year: exp['year'].toString(),
                      company: exp['company'] as String,
                      isSelected: isSelected,
                      isPast: isPast,
                      onTap: () {
                        setState(() => _selectedIndex = index);
                        _timelineController.forward(from: 0);
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMobileTimeline(List<Map<String, dynamic>> experiences) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: experiences.asMap().entries.map((entry) {
          final index = entry.key;
          final exp = entry.value;
          final isSelected = index == _selectedIndex;
          final isPast = index <= _selectedIndex;

          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _MobileTimelineNode(
              year: exp['year'].toString(),
              company: exp['company'] as String,
              isSelected: isSelected,
              isPast: isPast,
              onTap: () {
                setState(() => _selectedIndex = index);
                _timelineController.forward(from: 0);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildExperienceDetail(bool isMobile) {
    final exp = PortfolioData.experience[_selectedIndex];
    final hasMetrics = exp.containsKey('metrics');

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: AnimatedCard(
        key: ValueKey(_selectedIndex),
        padding: EdgeInsets.all(isMobile ? 20 : 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exp['company'] as String,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exp['role'] as String,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppTheme.primary,
                            ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppTheme.primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    exp['period'] as String,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppTheme.primary,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              exp['description'] as String,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            if (hasMetrics) ...[
              _buildMetricsRow(Map<String, dynamic>.from(exp['metrics'] as Map)),
              const SizedBox(height: 24),
            ],
            _buildHighlights(exp['highlights'] as List<dynamic>),
            const SizedBox(height: 24),
            _buildTechStack(exp['tech'] as List<dynamic>),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsRow(Map<String, dynamic> metrics) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.1),
            AppTheme.secondary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          if (metrics.containsKey('downloads'))
            _MetricBadge(
              value: metrics['downloads'] as String,
              label: 'Downloads',
              icon: Icons.download,
            ),
          if (metrics.containsKey('rating'))
            _MetricBadge(
              value: metrics['rating'] as String,
              label: 'Rating',
              icon: Icons.star,
            ),
          if (metrics.containsKey('startupImprovement'))
            _MetricBadge(
              value: metrics['startupImprovement'] as String,
              label: 'Faster Startup',
              icon: Icons.speed,
            ),
        ],
      ),
    );
  }

  Widget _buildHighlights(List<dynamic> highlights) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'KEY ACHIEVEMENTS',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.textMuted,
                letterSpacing: 1,
              ),
        ),
        const SizedBox(height: 16),
        ...highlights.map((highlight) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.secondary],
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    highlight as String,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTechStack(List<dynamic> tech) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TECHNOLOGIES',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.textMuted,
                letterSpacing: 1,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tech.map((t) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppTheme.border),
              ),
              child: Text(
                t as String,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _TimelineNode extends StatefulWidget {
  final String year;
  final String company;
  final bool isSelected;
  final bool isPast;
  final VoidCallback onTap;

  const _TimelineNode({
    required this.year,
    required this.company,
    required this.isSelected,
    required this.isPast,
    required this.onTap,
  });

  @override
  State<_TimelineNode> createState() => _TimelineNodeState();
}

class _TimelineNodeState extends State<_TimelineNode>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    if (widget.isSelected) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(_TimelineNode oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isSelected && oldWidget.isSelected) {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: widget.isSelected || _isHovered
                        ? AppTheme.primary
                        : AppTheme.textMuted,
                    fontWeight:
                        widget.isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
              child: Text(widget.year),
            ),
            const SizedBox(height: 12),
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                final scale =
                    widget.isSelected ? 1 + _pulseController.value * 0.1 : 1.0;
                return Transform.scale(
                  scale: _isHovered ? 1.2 : scale,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: widget.isPast || _isHovered
                          ? const LinearGradient(
                              colors: [AppTheme.primary, AppTheme.secondary],
                            )
                          : null,
                      color:
                          widget.isPast || _isHovered ? null : AppTheme.border,
                      boxShadow: widget.isSelected
                          ? [
                              BoxShadow(
                                color: AppTheme.primary.withValues(alpha: 0.5),
                                blurRadius: 12,
                                spreadRadius: 2,
                              ),
                            ]
                          : null,
                    ),
                    child: widget.isSelected
                        ? Center(
                            child: Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          )
                        : null,
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    color: widget.isSelected || _isHovered
                        ? AppTheme.textPrimary
                        : AppTheme.textMuted,
                    fontWeight:
                        widget.isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
              child: Text(
                widget.company,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileTimelineNode extends StatefulWidget {
  final String year;
  final String company;
  final bool isSelected;
  final bool isPast;
  final VoidCallback onTap;

  const _MobileTimelineNode({
    required this.year,
    required this.company,
    required this.isSelected,
    required this.isPast,
    required this.onTap,
  });

  @override
  State<_MobileTimelineNode> createState() => _MobileTimelineNodeState();
}

class _MobileTimelineNodeState extends State<_MobileTimelineNode> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? AppTheme.primary.withValues(alpha: 0.1)
              : AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isSelected ? AppTheme.primary : AppTheme.border,
          ),
        ),
        child: Column(
          children: [
            Text(
              widget.year,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color:
                        widget.isSelected ? AppTheme.primary : AppTheme.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.company,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: widget.isSelected
                        ? AppTheme.textPrimary
                        : AppTheme.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricBadge extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _MetricBadge({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: AppTheme.primary),
            const SizedBox(width: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textMuted,
              ),
        ),
      ],
    );
  }
}

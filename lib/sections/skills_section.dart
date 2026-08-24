import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';

class SkillsSection extends StatefulWidget {
  final GlobalKey sectionKey;

  const SkillsSection({
    super.key,
    required this.sectionKey,
  });

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with SingleTickerProviderStateMixin {
  String? _hoveredSkill;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final skills = PortfolioData.skills;
    final categories = skills.map((s) => s['category'] as String).toSet().toList();

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollReveal(
            child: const SectionTitle(
              title: 'SKILLS',
              subtitle: 'Technologies I work with',
            ),
          ),
          const SizedBox(height: 32),
          ...categories.asMap().entries.map((entry) {
            final index = entry.key;
            final category = entry.value;
            final categorySkills =
                skills.where((s) => s['category'] == category).toList();

            return ScrollReveal(
              delay: Duration(milliseconds: 100 * index),
              child: _buildCategorySection(category, categorySkills, isMobile),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCategorySection(
    String category,
    List<Map<String, dynamic>> skills,
    bool isMobile,
  ) {
    final categoryColor = _getCategoryColor(category);

    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: categoryColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                category.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: categoryColor,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: skills.map((skill) {
              return _SkillChip(
                name: skill['name'] as String,
                level: skill['level'] as double,
                color: categoryColor,
                isHovered: _hoveredSkill == skill['name'],
                onHover: (hovered) {
                  setState(() {
                    _hoveredSkill = hovered ? skill['name'] as String : null;
                  });
                },
                pulseAnimation: _pulseController,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'mobile':
        return AppTheme.primary;
      case 'ai/backend':
        return AppTheme.secondary;
      case 'backend':
        return AppTheme.success;
      case 'infrastructure':
        return AppTheme.warning;
      default:
        return AppTheme.primary;
    }
  }
}

class _SkillChip extends StatefulWidget {
  final String name;
  final double level;
  final Color color;
  final bool isHovered;
  final Function(bool) onHover;
  final Animation<double> pulseAnimation;

  const _SkillChip({
    required this.name,
    required this.level,
    required this.color,
    required this.isHovered,
    required this.onHover,
    required this.pulseAnimation,
  });

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _levelController;
  late Animation<double> _levelAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _levelController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _levelAnimation = Tween<double>(begin: 0, end: widget.level).animate(
      CurvedAnimation(parent: _levelController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _levelController.dispose();
    super.dispose();
  }

  void _triggerAnimation() {
    if (!_hasAnimated) {
      _hasAnimated = true;
      _levelController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _triggerAnimation();
    });

    return MouseRegion(
      onEnter: (_) => widget.onHover(true),
      onExit: (_) => widget.onHover(false),
      child: AnimatedBuilder(
        animation: Listenable.merge([_levelAnimation, widget.pulseAnimation]),
        builder: (context, child) {
          final glowIntensity = widget.isHovered
              ? 0.3 + widget.pulseAnimation.value * 0.1
              : 0.0;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: widget.isHovered
                  ? widget.color.withValues(alpha: 0.1)
                  : AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.isHovered
                    ? widget.color
                    : AppTheme.border,
                width: widget.isHovered ? 1.5 : 1,
              ),
              boxShadow: widget.isHovered
                  ? [
                      BoxShadow(
                        color: widget.color.withValues(alpha: glowIntensity),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.name,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: widget.isHovered
                                ? widget.color
                                : AppTheme.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    if (widget.isHovered) ...[
                      const SizedBox(width: 8),
                      Text(
                        '${(widget.level * 100).toInt()}%',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: widget.color,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ],
                ),
                if (widget.isHovered) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 100,
                    height: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: Stack(
                        children: [
                          Container(
                            color: AppTheme.border,
                          ),
                          FractionallySizedBox(
                            widthFactor: _levelAnimation.value,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    widget.color,
                                    widget.color.withValues(alpha: 0.7),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/animated_card.dart';

class ProjectsSection extends StatefulWidget {
  final GlobalKey sectionKey;
  final Offset mousePosition;

  const ProjectsSection({
    super.key,
    required this.sectionKey,
    required this.mousePosition,
  });

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection>
    with TickerProviderStateMixin {
  int? _expandedProjectIndex;
  late AnimationController _backgroundController;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final projects = PortfolioData.projects;

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollReveal(
            child: const SectionTitle(
              title: 'PROJECTS',
              subtitle: 'Production systems at scale',
            ),
          ),
          const SizedBox(height: 32),
          if (isMobile)
            _buildMobileProjects(projects)
          else
            _buildDesktopProjects(projects),
        ],
      ),
    );
  }

  Widget _buildDesktopProjects(List<Map<String, dynamic>> projects) {
    final featured = projects.where((p) => p['featured'] == true).toList();
    final other = projects.where((p) => p['featured'] != true).toList();

    return Column(
      children: [
        ...featured.asMap().entries.map((entry) {
          final index = entry.key;
          final project = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: ScrollReveal(
              delay: Duration(milliseconds: 200 * index),
              child: _FeaturedProjectCard(
                project: project,
                isExpanded: _expandedProjectIndex == index,
                onTap: () {
                  setState(() {
                    _expandedProjectIndex =
                        _expandedProjectIndex == index ? null : index;
                  });
                },
                mousePosition: widget.mousePosition,
              ),
            ),
          );
        }),
        const SizedBox(height: 32),
        Row(
          children: other.asMap().entries.map((entry) {
            final index = entry.key;
            final project = entry.value;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: index > 0 ? 16 : 0,
                  right: index < other.length - 1 ? 16 : 0,
                ),
                child: ScrollReveal(
                  delay: Duration(milliseconds: 400 + 100 * index),
                  child: _ProjectCard(project: project),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMobileProjects(List<Map<String, dynamic>> projects) {
    return Column(
      children: projects.asMap().entries.map((entry) {
        final index = entry.key;
        final project = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: ScrollReveal(
            delay: Duration(milliseconds: 100 * index),
            child: _ProjectCard(
              project: project,
              isFeatured: project['featured'] == true,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _FeaturedProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isExpanded;
  final VoidCallback onTap;
  final Offset mousePosition;

  const _FeaturedProjectCard({
    required this.project,
    required this.isExpanded,
    required this.onTap,
    required this.mousePosition,
  });

  @override
  State<_FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<_FeaturedProjectCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _visualizationController;

  @override
  void initState() {
    super.initState();
    _visualizationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _visualizationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAiSdlc = widget.project['title'] == 'AI-SDLC Platform';

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.surface,
                AppTheme.surfaceLight.withValues(alpha: 0.5),
              ],
            ),
            border: Border.all(
              color: _isHovered
                  ? AppTheme.primary.withValues(alpha: 0.5)
                  : AppTheme.border,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppTheme.primary.withValues(alpha: 0.15)
                    : Colors.black.withValues(alpha: 0.2),
                blurRadius: _isHovered ? 40 : 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _visualizationController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: ProjectBackgroundPainter(
                          animationValue: _visualizationController.value,
                          isHovered: _isHovered,
                          isAiProject: isAiSdlc,
                          mousePosition: widget.mousePosition,
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 20),
                        _buildDescription(),
                        const SizedBox(height: 20),
                        _buildTechStack(),
                        if (widget.isExpanded) ...[
                          const SizedBox(height: 24),
                          _buildHighlights(),
                          const SizedBox(height: 20),
                          _buildLinks(),
                        ],
                        const SizedBox(height: 12),
                        _buildExpandIndicator(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final category = widget.project['category'] as String;
    final categoryColor = _getCategoryColor(category);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: categoryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: categoryColor.withValues(alpha: 0.3)),
                ),
                child: Text(
                  category.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: categoryColor,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.project['title'] as String,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.project['subtitle'] as String,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
              ),
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppTheme.primary.withValues(alpha: 0.1)
                : AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? AppTheme.primary : AppTheme.border,
            ),
          ),
          child: Icon(
            _isHovered ? Icons.arrow_outward : Icons.open_in_new,
            color: _isHovered ? AppTheme.primary : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      widget.project['description'] as String,
      style: Theme.of(context).textTheme.bodyLarge,
      maxLines: widget.isExpanded ? null : 2,
      overflow: widget.isExpanded ? null : TextOverflow.ellipsis,
    );
  }

  Widget _buildTechStack() {
    final tech = widget.project['tech'] as List<dynamic>;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tech.map((t) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2)),
          ),
          child: Text(
            t as String,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w500,
                ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHighlights() {
    final highlights = widget.project['highlights'] as List<dynamic>;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: widget.isExpanded ? 1.0 : 0.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KEY FEATURES',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppTheme.textMuted,
                  letterSpacing: 1,
                ),
          ),
          const SizedBox(height: 16),
          ...highlights.map((h) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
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
                      h as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildLinks() {
    final rawLinks = widget.project['links'];
    if (rawLinks == null) return const SizedBox.shrink();
    final links = Map<String, dynamic>.from(rawLinks as Map);
    if (links.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: links.entries.map((entry) {
        FaIconData icon;
        String label;
        
        switch (entry.key) {
          case 'playStore':
            icon = FontAwesomeIcons.googlePlay;
            label = 'Play Store';
            break;
          case 'appStore':
            icon = FontAwesomeIcons.appStore;
            label = 'App Store';
            break;
          case 'website':
            icon = FontAwesomeIcons.globe;
            label = 'Website';
            break;
          case 'github':
            icon = FontAwesomeIcons.github;
            label = 'GitHub';
            break;
          default:
            icon = FontAwesomeIcons.link;
            label = entry.key;
        }

        return _LinkButton(
          icon: icon,
          label: label,
          url: entry.value as String,
        );
      }).toList(),
    );
  }

  Widget _buildExpandIndicator() {
    return Center(
      child: AnimatedRotation(
        duration: const Duration(milliseconds: 300),
        turns: widget.isExpanded ? 0.5 : 0,
        child: Icon(
          Icons.keyboard_arrow_down,
          color: AppTheme.textMuted,
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'ai':
        return AppTheme.secondary;
      case 'mobile':
        return AppTheme.primary;
      case 'backend':
        return AppTheme.success;
      case 'open source':
        return AppTheme.warning;
      default:
        return AppTheme.primary;
    }
  }
}

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isFeatured;

  const _ProjectCard({
    required this.project,
    this.isFeatured = false,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedCard(
        padding: const EdgeInsets.all(24),
        borderColor: _isHovered ? AppTheme.primary : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCategoryBadge(),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  transform: Matrix4.translationValues(
                    _isHovered ? 4 : 0,
                    _isHovered ? -4 : 0,
                    0,
                  ),
                  child: Icon(
                    Icons.arrow_outward,
                    color: _isHovered ? AppTheme.primary : AppTheme.textMuted,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              widget.project['title'] as String,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.project['subtitle'] as String,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
            const SizedBox(height: 16),
            _buildTechTags(),
            const SizedBox(height: 16),
            _buildProjectLinks(),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectLinks() {
    final rawLinks = widget.project['links'];
    if (rawLinks == null) return const SizedBox.shrink();
    final links = Map<String, dynamic>.from(rawLinks as Map);
    if (links.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: links.entries.take(2).map((entry) {
        FaIconData icon;
        
        switch (entry.key) {
          case 'playStore':
            icon = FontAwesomeIcons.googlePlay;
            break;
          case 'appStore':
            icon = FontAwesomeIcons.appStore;
            break;
          case 'website':
            icon = FontAwesomeIcons.globe;
            break;
          default:
            icon = FontAwesomeIcons.link;
        }

        return GestureDetector(
          onTap: () async {
            final uri = Uri.parse(entry.value as String);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppTheme.border),
            ),
            child: FaIcon(icon, size: 14, color: AppTheme.textSecondary),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategoryBadge() {
    final category = widget.project['category'] as String;
    final color = _getCategoryColor(category);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        category.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  Widget _buildTechTags() {
    final tech = (widget.project['tech'] as List<dynamic>).take(3).toList();

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: tech.map((t) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppTheme.border),
          ),
          child: Text(
            t as String,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textMuted,
                ),
          ),
        );
      }).toList(),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'ai':
        return AppTheme.secondary;
      case 'mobile':
        return AppTheme.primary;
      case 'backend':
        return AppTheme.success;
      case 'open source':
        return AppTheme.warning;
      default:
        return AppTheme.primary;
    }
  }
}

class ProjectBackgroundPainter extends CustomPainter {
  final double animationValue;
  final bool isHovered;
  final bool isAiProject;
  final Offset mousePosition;

  ProjectBackgroundPainter({
    required this.animationValue,
    required this.isHovered,
    required this.isAiProject,
    required this.mousePosition,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (isAiProject) {
      _paintAiNetwork(canvas, size);
    } else {
      _paintLogisticsFlow(canvas, size);
    }
  }

  void _paintAiNetwork(Canvas canvas, Size size) {
    final nodes = [
      Offset(size.width * 0.8, size.height * 0.2),
      Offset(size.width * 0.9, size.height * 0.4),
      Offset(size.width * 0.85, size.height * 0.6),
      Offset(size.width * 0.95, size.height * 0.8),
    ];

    final paint = Paint()
      ..color = AppTheme.primary.withValues(alpha: isHovered ? 0.15 : 0.08)
      ..strokeWidth = 1;

    for (int i = 0; i < nodes.length - 1; i++) {
      canvas.drawLine(nodes[i], nodes[i + 1], paint);
    }

    for (final node in nodes) {
      final glowPaint = Paint()
        ..color = AppTheme.primary.withValues(alpha: isHovered ? 0.2 : 0.1)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);
      canvas.drawCircle(node, 30, glowPaint);

      final nodePaint = Paint()
        ..color = AppTheme.primary.withValues(alpha: isHovered ? 0.4 : 0.2);
      canvas.drawCircle(node, 4, nodePaint);
    }

    final packetProgress = animationValue;
    if (nodes.length >= 2) {
      final segmentIndex = (packetProgress * (nodes.length - 1)).floor();
      final segmentProgress = (packetProgress * (nodes.length - 1)) % 1;
      
      if (segmentIndex < nodes.length - 1) {
        final from = nodes[segmentIndex];
        final to = nodes[segmentIndex + 1];
        final packetPos = Offset(
          from.dx + (to.dx - from.dx) * segmentProgress,
          from.dy + (to.dy - from.dy) * segmentProgress,
        );

        final packetGlow = Paint()
          ..color = AppTheme.secondary.withValues(alpha: 0.5)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
        canvas.drawCircle(packetPos, 6, packetGlow);

        final packetPaint = Paint()..color = AppTheme.secondary;
        canvas.drawCircle(packetPos, 3, packetPaint);
      }
    }
  }

  void _paintLogisticsFlow(Canvas canvas, Size size) {
    final path = Path();
    path.moveTo(size.width * 0.7, size.height * 0.1);
    path.quadraticBezierTo(
      size.width * 0.9,
      size.height * 0.3,
      size.width * 0.85,
      size.height * 0.5,
    );
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.7,
      size.width * 0.95,
      size.height * 0.9,
    );

    final paint = Paint()
      ..color = AppTheme.success.withValues(alpha: isHovered ? 0.15 : 0.08)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawPath(path, paint);

    final metrics = path.computeMetrics().first;
    final packetOffset = metrics.getTangentForOffset(
      metrics.length * animationValue,
    );
    
    if (packetOffset != null) {
      final packetGlow = Paint()
        ..color = AppTheme.success.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(packetOffset.position, 6, packetGlow);

      final packetPaint = Paint()..color = AppTheme.success;
      canvas.drawCircle(packetOffset.position, 3, packetPaint);
    }
  }

  @override
  bool shouldRepaint(covariant ProjectBackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.isHovered != isHovered;
  }
}

class _LinkButton extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final String url;

  const _LinkButton({
    required this.icon,
    required this.label,
    required this.url,
  });

  @override
  State<_LinkButton> createState() => _LinkButtonState();
}

class _LinkButtonState extends State<_LinkButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(widget.url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppTheme.primary.withValues(alpha: 0.1)
                : AppTheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _isHovered ? AppTheme.primary : AppTheme.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                widget.icon,
                size: 16,
                color: _isHovered ? AppTheme.primary : AppTheme.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: _isHovered ? AppTheme.primary : AppTheme.textSecondary,
                    ),
              ),
              if (_isHovered) ...[
                const SizedBox(width: 6),
                Icon(
                  Icons.arrow_outward,
                  size: 14,
                  color: AppTheme.primary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme.dart';
import 'core/theme_controller.dart';
import 'core/scroll_controller.dart';
import 'core/mouse_controller.dart';
import 'animations/animated_background.dart';
import 'widgets/navigation.dart';
import 'widgets/custom_cursor.dart';
import 'widgets/loading_screen.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/ai_capabilities_section.dart';
import 'sections/experience_section.dart';
import 'sections/ai_sdlc_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'sections/contact_section.dart';

class PortfolioPage extends StatefulWidget {
  final ThemeController themeController;
  
  const PortfolioPage({super.key, required this.themeController});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage>
    with TickerProviderStateMixin {
  late PortfolioScrollController _scrollController;
  late MouseController _mouseController;
  
  bool _isLoading = true;
  bool _reducedMotion = false;
  String _cursorTarget = '';

  @override
  void initState() {
    super.initState();
    _scrollController = PortfolioScrollController();
    _mouseController = MouseController();
    
    _checkReducedMotion();
  }

  void _checkReducedMotion() {
    final mediaQuery = WidgetsBinding.instance.platformDispatcher.views.first;
    _reducedMotion = mediaQuery.platformDispatcher.accessibilityFeatures.reduceMotion;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _mouseController.dispose();
    super.dispose();
  }

  void _onLoadingComplete() {
    setState(() => _isLoading = false);
  }

  void _onMouseMove(PointerHoverEvent event) {
    _mouseController.updatePosition(event.position);
  }

  void _onCursorTargetChanged(String target) {
    setState(() => _cursorTarget = target);
    _mouseController.setHoverTarget(target);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isMobile = Responsive.isMobile(context);
    
    _mouseController.updateScreenSize(screenSize);

    if (_isLoading && !_reducedMotion) {
      return LoadingScreen(
        onComplete: _onLoadingComplete,
        duration: const Duration(milliseconds: 2500),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: MouseRegion(
        onHover: isMobile ? null : _onMouseMove,
        cursor: isMobile ? SystemMouseCursors.basic : SystemMouseCursors.none,
        child: Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: ListenableBuilder(
                  listenable: _mouseController,
                  builder: (context, child) {
                    return AnimatedBackground(
                      mousePosition: _mouseController.position,
                      reducedMotion: _reducedMotion,
                      isDark: widget.themeController.isDark,
                    );
                  },
                ),
              ),
            ),

            ListenableBuilder(
              listenable: _scrollController,
              builder: (context, child) {
                return CustomScrollView(
                  controller: _scrollController.scrollController,
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: ListenableBuilder(
                        listenable: _mouseController,
                        builder: (context, child) {
                          return HeroSection(
                            sectionKey: _scrollController.sectionKeys['hero']!,
                            mousePosition: _mouseController.position,
                            animate: !_reducedMotion,
                          );
                        },
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: AboutSection(
                        sectionKey: _scrollController.sectionKeys['about']!,
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: ListenableBuilder(
                        listenable: _mouseController,
                        builder: (context, child) {
                          return AiCapabilitiesSection(
                            sectionKey: _scrollController.sectionKeys['ai-capabilities']!,
                            mousePosition: _mouseController.position,
                          );
                        },
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: ExperienceSection(
                        sectionKey: _scrollController.sectionKeys['experience']!,
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: ListenableBuilder(
                        listenable: _mouseController,
                        builder: (context, child) {
                          return AiSdlcSection(
                            sectionKey: _scrollController.sectionKeys['ai-sdlc']!,
                            mousePosition: _mouseController.position,
                          );
                        },
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: ListenableBuilder(
                        listenable: _mouseController,
                        builder: (context, child) {
                          return ProjectsSection(
                            sectionKey: _scrollController.sectionKeys['projects']!,
                            mousePosition: _mouseController.position,
                          );
                        },
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: SkillsSection(
                        sectionKey: _scrollController.sectionKeys['skills']!,
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: ContactSection(
                        sectionKey: _scrollController.sectionKeys['contact']!,
                      ),
                    ),

                    const SliverToBoxAdapter(
                      child: SizedBox(height: 40),
                    ),
                  ],
                );
              },
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.background,
                      AppTheme.background.withValues(alpha: 0.9),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.7, 1],
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: ListenableBuilder(
                    listenable: _scrollController,
                    builder: (context, child) {
                      return PortfolioNavigation(
                        activeSection: _scrollController.activeSection,
                        onSectionTap: _scrollController.scrollToSection,
                        scrollProgress: _scrollController.normalizedScroll,
                        isDark: widget.themeController.isDark,
                        onThemeToggle: widget.themeController.toggleTheme,
                      );
                    },
                  ),
                ),
              ),
            ),

            ListenableBuilder(
              listenable: _scrollController,
              builder: (context, child) {
                return ScrollProgressIndicator(
                  progress: _scrollController.normalizedScroll,
                );
              },
            ),

            if (!isMobile)
              ListenableBuilder(
                listenable: _mouseController,
                builder: (context, child) {
                  return CustomCursorOverlay(
                    position: _mouseController.position,
                    hoverTarget: _mouseController.hoverTarget,
                    isHovering: _mouseController.isHovering,
                    enabled: !_reducedMotion,
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

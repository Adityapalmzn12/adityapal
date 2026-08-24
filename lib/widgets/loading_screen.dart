import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';

class LoadingScreen extends StatefulWidget {
  final VoidCallback onComplete;
  final Duration duration;

  const LoadingScreen({
    super.key,
    required this.onComplete,
    this.duration = const Duration(milliseconds: 2000),
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _exitController;
  late List<Animation<double>> _itemAnimations;
  late Animation<double> _logoAnimation;
  late Animation<double> _exitAnimation;

  final List<Map<String, dynamic>> _loadingItems = [
    {'label': 'Flutter', 'delay': 0.0},
    {'label': 'AI Engine', 'delay': 0.15},
    {'label': 'Architecture', 'delay': 0.3},
    {'label': 'Real-Time', 'delay': 0.45},
  ];

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOutCubic),
    );

    _exitAnimation = CurvedAnimation(
      parent: _exitController,
      curve: Curves.easeInCubic,
    );

    _itemAnimations = _loadingItems.map((item) {
      final delay = item['delay'] as double;
      return CurvedAnimation(
        parent: _controller,
        curve: Interval(delay, delay + 0.3, curve: Curves.easeOutCubic),
      );
    }).toList();

    _controller.forward();

    Future.delayed(widget.duration, () {
      if (mounted) {
        _exitController.forward().then((_) {
          widget.onComplete();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_controller, _exitController]),
      builder: (context, child) {
        return Opacity(
          opacity: 1 - _exitAnimation.value,
          child: Transform.scale(
            scale: 1 + _exitAnimation.value * 0.1,
            child: Container(
              color: AppTheme.background,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLoadingIndicator(),
                    const SizedBox(height: 48),
                    _buildLoadingItems(),
                    const SizedBox(height: 48),
                    _buildLogo(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return Opacity(
      opacity: _controller.value < 0.6 ? 1.0 : 1 - ((_controller.value - 0.6) / 0.4),
      child: Text(
        'INITIALIZING SYSTEM...',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.primary,
              letterSpacing: 3,
            ),
      ),
    );
  }

  Widget _buildLoadingItems() {
    return Column(
      children: _loadingItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final animation = _itemAnimations[index];

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 140,
                child: Text(
                  item['label'] as String,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                  textAlign: TextAlign.right,
                ),
              ),
              const SizedBox(width: 16),
              AnimatedBuilder(
                animation: animation,
                builder: (context, child) {
                  return Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: animation.value > 0.5
                          ? AppTheme.success.withValues(alpha: 0.2)
                          : AppTheme.surface,
                      border: Border.all(
                        color: animation.value > 0.5
                            ? AppTheme.success
                            : AppTheme.border,
                      ),
                    ),
                    child: animation.value > 0.5
                        ? const Icon(
                            Icons.check,
                            size: 14,
                            color: AppTheme.success,
                          )
                        : SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(
                                AppTheme.primary.withValues(alpha: animation.value),
                              ),
                            ),
                          ),
                  );
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: _logoAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _logoAnimation.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _logoAnimation.value)),
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppTheme.primary, AppTheme.secondary, AppTheme.accent],
              ).createShader(bounds),
              child: Text(
                PortfolioData.name,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 4,
                    ),
              ),
            ),
          ),
        );
      },
    );
  }
}

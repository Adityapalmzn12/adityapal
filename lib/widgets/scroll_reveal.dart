import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

enum RevealDirection { up, down, left, right, scale, fade }

class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offset;
  final RevealDirection direction;
  final Curve curve;
  final double visibilityThreshold;

  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.offset = 50,
    this.direction = RevealDirection.up,
    this.curve = Curves.easeOutCubic,
    this.visibilityThreshold = 0.1,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasAnimated = false;
  final String _visibilityKey = UniqueKey().toString();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (_hasAnimated) return;
    
    if (info.visibleFraction >= widget.visibilityThreshold) {
      _hasAnimated = true;
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  Offset get _startOffset {
    switch (widget.direction) {
      case RevealDirection.up:
        return Offset(0, widget.offset);
      case RevealDirection.down:
        return Offset(0, -widget.offset);
      case RevealDirection.left:
        return Offset(widget.offset, 0);
      case RevealDirection.right:
        return Offset(-widget.offset, 0);
      case RevealDirection.scale:
      case RevealDirection.fade:
        return Offset.zero;
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(_visibilityKey),
      onVisibilityChanged: _onVisibilityChanged,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          double scale = 1.0;
          if (widget.direction == RevealDirection.scale) {
            scale = 0.9 + 0.1 * _animation.value;
          }

          return Opacity(
            opacity: _animation.value,
            child: Transform.translate(
              offset: Offset(
                _startOffset.dx * (1 - _animation.value),
                _startOffset.dy * (1 - _animation.value),
              ),
              child: Transform.scale(
                scale: scale,
                child: widget.child,
              ),
            ),
          );
        },
      ),
    );
  }
}

class StaggeredScrollReveal extends StatelessWidget {
  final List<Widget> children;
  final Duration baseDelay;
  final Duration staggerDelay;
  final Duration duration;
  final RevealDirection direction;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final bool isRow;

  const StaggeredScrollReveal({
    super.key,
    required this.children,
    this.baseDelay = Duration.zero,
    this.staggerDelay = const Duration(milliseconds: 100),
    this.duration = const Duration(milliseconds: 600),
    this.direction = RevealDirection.up,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.min,
    this.isRow = false,
  });

  @override
  Widget build(BuildContext context) {
    final wrappedChildren = List.generate(children.length, (index) {
      return ScrollReveal(
        delay: baseDelay + Duration(
          milliseconds: staggerDelay.inMilliseconds * index,
        ),
        duration: duration,
        direction: direction,
        child: children[index],
      );
    });

    if (isRow) {
      return Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: wrappedChildren,
      );
    }

    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: wrappedChildren,
    );
  }
}

class ParallaxContainer extends StatefulWidget {
  final Widget child;
  final double intensity;
  final Offset mousePosition;

  const ParallaxContainer({
    super.key,
    required this.child,
    this.intensity = 20,
    required this.mousePosition,
  });

  @override
  State<ParallaxContainer> createState() => _ParallaxContainerState();
}

class _ParallaxContainerState extends State<ParallaxContainer> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final normalizedX = (widget.mousePosition.dx / size.width - 0.5) * 2;
    final normalizedY = (widget.mousePosition.dy / size.height - 0.5) * 2;

    return Transform.translate(
      offset: Offset(
        normalizedX * widget.intensity,
        normalizedY * widget.intensity,
      ),
      child: widget.child,
    );
  }
}

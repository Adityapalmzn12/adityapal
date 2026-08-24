import 'package:flutter/material.dart';

class AnimatedText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration delay;
  final Duration duration;
  final bool animate;
  final TextAnimationType type;

  const AnimatedText({
    super.key,
    required this.text,
    this.style,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 800),
    this.animate = true,
    this.type = TextAnimationType.fadeSlide,
  });

  @override
  State<AnimatedText> createState() => _AnimatedTextState();
}

enum TextAnimationType {
  fadeSlide,
  characterReveal,
  wordReveal,
  blurReveal,
  clipReveal,
}

class _AnimatedTextState extends State<AnimatedText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    if (widget.animate) {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.animate) {
      return Text(widget.text, style: widget.style);
    }

    switch (widget.type) {
      case TextAnimationType.fadeSlide:
        return _buildFadeSlide();
      case TextAnimationType.characterReveal:
        return _buildCharacterReveal();
      case TextAnimationType.wordReveal:
        return _buildWordReveal();
      case TextAnimationType.blurReveal:
        return _buildBlurReveal();
      case TextAnimationType.clipReveal:
        return _buildClipReveal();
    }
  }

  Widget _buildFadeSlide() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animation.value)),
            child: Text(widget.text, style: widget.style),
          ),
        );
      },
    );
  }

  Widget _buildCharacterReveal() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final visibleChars = (widget.text.length * _animation.value).floor();
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(widget.text.length, (index) {
            final isVisible = index < visibleChars;
            final charProgress = isVisible
                ? 1.0
                : (index == visibleChars
                    ? (_animation.value * widget.text.length) % 1
                    : 0.0);

            return Opacity(
              opacity: charProgress,
              child: Transform.translate(
                offset: Offset(0, 10 * (1 - charProgress)),
                child: Text(
                  widget.text[index],
                  style: widget.style,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildWordReveal() {
    final words = widget.text.split(' ');
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Wrap(
          children: List.generate(words.length, (index) {
            final wordStart = index / words.length;
            final wordEnd = (index + 1) / words.length;
            final wordProgress =
                ((_animation.value - wordStart) / (wordEnd - wordStart))
                    .clamp(0.0, 1.0);

            return Padding(
              padding: EdgeInsets.only(right: index < words.length - 1 ? 8 : 0),
              child: Opacity(
                opacity: wordProgress,
                child: Transform.translate(
                  offset: Offset(0, 15 * (1 - wordProgress)),
                  child: Text(
                    words[index],
                    style: widget.style,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildBlurReveal() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final blurAmount = 10 * (1 - _animation.value);
        return ImageFiltered(
          imageFilter:
              ColorFilter.mode(Colors.transparent, BlendMode.srcOver),
          child: Opacity(
            opacity: _animation.value,
            child: Transform.scale(
              scale: 0.95 + 0.05 * _animation.value,
              child: Text(widget.text, style: widget.style),
            ),
          ),
        );
      },
    );
  }

  Widget _buildClipReveal() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: _animation.value,
            child: Text(widget.text, style: widget.style),
          ),
        );
      },
    );
  }
}

class StaggeredTextReveal extends StatefulWidget {
  final List<String> lines;
  final TextStyle? style;
  final Duration baseDelay;
  final Duration staggerDelay;
  final Duration duration;
  final bool animate;
  final CrossAxisAlignment alignment;

  const StaggeredTextReveal({
    super.key,
    required this.lines,
    this.style,
    this.baseDelay = Duration.zero,
    this.staggerDelay = const Duration(milliseconds: 150),
    this.duration = const Duration(milliseconds: 600),
    this.animate = true,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  State<StaggeredTextReveal> createState() => _StaggeredTextRevealState();
}

class _StaggeredTextRevealState extends State<StaggeredTextReveal> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: widget.alignment,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.lines.length, (index) {
        return AnimatedText(
          text: widget.lines[index],
          style: widget.style,
          delay: widget.baseDelay +
              Duration(
                  milliseconds:
                      widget.staggerDelay.inMilliseconds * index),
          duration: widget.duration,
          animate: widget.animate,
        );
      }),
    );
  }
}

class AnimatedCounter extends StatefulWidget {
  final String value;
  final TextStyle? style;
  final Duration delay;
  final Duration duration;
  final bool animate;

  const AnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 1500),
    this.animate = true,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    if (widget.animate) {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final numericPart = widget.value.replaceAll(RegExp(r'[^0-9.]'), '');
    final suffix = widget.value.replaceAll(RegExp(r'[0-9.]'), '');
    final numericValue = double.tryParse(numericPart) ?? 0;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final currentValue = numericValue * _animation.value;
        final displayValue = numericValue >= 1
            ? currentValue.toStringAsFixed(numericValue % 1 == 0 ? 0 : 1)
            : currentValue.toStringAsFixed(1);

        return Text(
          '$displayValue$suffix',
          style: widget.style,
        );
      },
    );
  }
}

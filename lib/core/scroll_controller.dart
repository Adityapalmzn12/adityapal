import 'package:flutter/material.dart';

class PortfolioScrollController extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();
  
  double _scrollOffset = 0;
  double _scrollVelocity = 0;
  double _lastScrollPosition = 0;
  DateTime _lastScrollTime = DateTime.now();
  String _activeSection = 'hero';
  
  final Map<String, GlobalKey> sectionKeys = {
    'hero': GlobalKey(),
    'about': GlobalKey(),
    'ai-capabilities': GlobalKey(),
    'experience': GlobalKey(),
    'ai-sdlc': GlobalKey(),
    'projects': GlobalKey(),
    'skills': GlobalKey(),
    'contact': GlobalKey(),
  };

  double get scrollOffset => _scrollOffset;
  double get scrollVelocity => _scrollVelocity;
  String get activeSection => _activeSection;
  double get normalizedScroll {
    if (!scrollController.hasClients) return 0;
    try {
      final maxScroll = scrollController.position.maxScrollExtent;
      if (maxScroll <= 0) return 0;
      return (_scrollOffset / maxScroll).clamp(0.0, 1.0);
    } catch (e) {
      return 0;
    }
  }

  PortfolioScrollController() {
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final now = DateTime.now();
    final timeDelta = now.difference(_lastScrollTime).inMilliseconds;
    
    if (timeDelta > 0) {
      final positionDelta = scrollController.offset - _lastScrollPosition;
      _scrollVelocity = (positionDelta / timeDelta * 1000).clamp(-2000, 2000);
    }
    
    _scrollOffset = scrollController.offset;
    _lastScrollPosition = scrollController.offset;
    _lastScrollTime = now;
    
    _updateActiveSection();
    notifyListeners();
  }

  void _updateActiveSection() {
    if (!scrollController.hasClients) return;
    
    final viewportHeight = scrollController.position.viewportDimension;
    final scrollTop = scrollController.offset;
    final threshold = viewportHeight * 0.3;

    for (final entry in sectionKeys.entries) {
      final key = entry.value;
      if (key.currentContext != null) {
        final box = key.currentContext!.findRenderObject() as RenderBox?;
        if (box != null) {
          final position = box.localToGlobal(Offset.zero);
          final sectionTop = position.dy + scrollTop;
          final sectionBottom = sectionTop + box.size.height;
          
          if (scrollTop + threshold >= sectionTop - viewportHeight * 0.5 &&
              scrollTop + threshold < sectionBottom) {
            if (_activeSection != entry.key) {
              _activeSection = entry.key;
            }
          }
        }
      }
    }
  }

  void scrollToSection(String section) {
    final key = sectionKeys[section];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }
}

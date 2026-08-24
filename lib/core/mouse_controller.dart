import 'package:flutter/material.dart';

class MouseController extends ChangeNotifier {
  Offset _position = Offset.zero;
  Offset _normalizedPosition = Offset.zero;
  Offset _velocity = Offset.zero;
  Offset _lastPosition = Offset.zero;
  DateTime _lastUpdateTime = DateTime.now();
  bool _isHovering = false;
  String _hoverTarget = '';
  Size _screenSize = Size.zero;

  Offset get position => _position;
  Offset get normalizedPosition => _normalizedPosition;
  Offset get velocity => _velocity;
  bool get isHovering => _isHovering;
  String get hoverTarget => _hoverTarget;

  void updateScreenSize(Size size) {
    _screenSize = size;
  }

  void updatePosition(Offset globalPosition) {
    final now = DateTime.now();
    final timeDelta = now.difference(_lastUpdateTime).inMilliseconds;
    
    if (timeDelta > 0) {
      final positionDelta = globalPosition - _lastPosition;
      _velocity = Offset(
        (positionDelta.dx / timeDelta * 1000).clamp(-1000, 1000),
        (positionDelta.dy / timeDelta * 1000).clamp(-1000, 1000),
      );
    }
    
    _position = globalPosition;
    _lastPosition = globalPosition;
    _lastUpdateTime = now;
    
    if (_screenSize.width > 0 && _screenSize.height > 0) {
      _normalizedPosition = Offset(
        (globalPosition.dx / _screenSize.width - 0.5) * 2,
        (globalPosition.dy / _screenSize.height - 0.5) * 2,
      );
    }
    
    notifyListeners();
  }

  void setHoverTarget(String target) {
    if (_hoverTarget != target) {
      _hoverTarget = target;
      _isHovering = target.isNotEmpty;
      notifyListeners();
    }
  }

  void clearHoverTarget() {
    if (_hoverTarget.isNotEmpty) {
      _hoverTarget = '';
      _isHovering = false;
      notifyListeners();
    }
  }

  Offset getParallaxOffset(double intensity) {
    return Offset(
      _normalizedPosition.dx * intensity,
      _normalizedPosition.dy * intensity,
    );
  }
}

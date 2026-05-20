import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ScalableTap extends StatefulWidget {
  const ScalableTap({
    required Widget child,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
    super.key,
  }) : _onTap = onTap,
       _child = child,
       _onLongPress = onLongPress;

  final Widget _child;
  final VoidCallback? _onTap;
  final VoidCallback? _onLongPress;

  @override
  State<ScalableTap> createState() => _ScalableTapState();
}

class _ScalableTapState extends State<ScalableTap> {
  bool _isTapped = false;

  bool get _isTapEnable => widget._onTap != null;

  void _onHighlightChanged(bool value) {
    setState(() {
      _isTapped = value;

      if (value) HapticFeedback.lightImpact();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget._onTap,
      onLongPress: widget._onLongPress,
      onTapDown: (_) => _isTapEnable ? _onHighlightChanged(true) : null,
      onTapUp: (_) => _isTapEnable ? _onHighlightChanged(false) : null,
      onTapCancel: () => _isTapEnable ? _onHighlightChanged(false) : null,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutQuad,
        scale: _isTapped ? 0.95 : 1,
        child: widget._child,
      ),
    );
  }
}

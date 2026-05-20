import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AnimatedFade extends StatelessWidget {
  const AnimatedFade({
    required AnimatedFadeState fadeState,
    required Widget firstChild,
    required Widget secondChild,
    Duration duration = const Duration(milliseconds: 300),
    super.key,
  }) : _duration = duration,
       _secondChild = secondChild,
       _firstChild = firstChild,
       _fadeState = fadeState;

  final AnimatedFadeState _fadeState;
  final Widget _firstChild;
  final Widget _secondChild;
  final Duration _duration;

  @override
  Widget build(BuildContext context) {
    // return Stack(
    //   children: [
    //     _firstChild,
    //     Opacity(opacity: 0.3, child: _secondChild),
    //   ],
    // );

    return AnimatedSwitcher(
      duration: _duration,
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: (_fadeState == AnimatedFadeState.showFirst
          ? KeyedSubtree(key: const ValueKey('first'), child: _firstChild)
          : KeyedSubtree(key: const ValueKey('second'), child: _secondChild)),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<AnimatedFadeState>('fadeState', _fadeState));
  }
}

enum AnimatedFadeState { showFirst, showSecond }

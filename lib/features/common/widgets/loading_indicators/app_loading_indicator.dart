import 'dart:math' as math;

import 'package:example_project/common/ui/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    Color color = AppColors.primary,
    double? size,
    super.key,
  }) : _color = color,
       _size = size;

  final Color _color;
  final double? _size;

  @override
  Widget build(BuildContext context) {
    return _DiscreteCircle(
      color: _color,
      size: _size ?? 32.w,
      secondCircleColor: _color.withValues(alpha: 0.5),
      thirdCircleColor: _color.withValues(alpha: 0.1),
    );
  }
}

class _DiscreteCircle extends StatefulWidget {
  const _DiscreteCircle({
    required Color color,
    required double size,
    required Color secondCircleColor,
    required Color thirdCircleColor,
  }) : _thirdCircleColor = thirdCircleColor,
       _secondCircleColor = secondCircleColor,
       _color = color,
       _size = size;

  final double _size;
  final Color _color;
  final Color _secondCircleColor;
  final Color _thirdCircleColor;

  @override
  State<_DiscreteCircle> createState() => _DiscreteCircleState();
}

class _DiscreteCircleState extends State<_DiscreteCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    final Color color = widget._color;
    final double size = widget._size;
    final double strokeWidth = size / 5;
    final Color secondRingColor = widget._secondCircleColor;
    final Color thirdRingColor = widget._thirdCircleColor;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (_, _) {
        return Stack(
          children: <Widget>[
            Transform.rotate(
              angle: _animationController.evalDouble(
                to: 2 * math.pi,
                begin: 0.68,
                end: 0.95,
                curve: Curves.easeOut,
              ),
              child: Visibility(
                visible: _animationController.value >= 0.5,
                child: _Arc.draw(
                  color: thirdRingColor,
                  size: size,
                  strokeWidth: strokeWidth,
                  startAngle: -math.pi / 2,
                  endAngle: _animationController.evalDouble(
                    from: math.pi / 2,
                    to: math.pi / (size * size),
                    begin: 0.7,
                    end: 0.95,
                    curve: Curves.easeOutSine,
                  ),
                  gradientFrom: 1.0,
                  gradientTo: 0.0,
                ),
              ),
            ),
            Visibility(
              visible: _animationController.value >= 0.5,
              child: _Arc.draw(
                color: secondRingColor,
                size: size,
                strokeWidth: strokeWidth,
                startAngle: -math.pi / 2,
                endAngle: _animationController.evalDouble(
                  from: -2 * math.pi,
                  to: math.pi / (size * size),
                  begin: 0.6,
                  end: 0.95,
                  curve: Curves.easeOutSine,
                ),
                gradientFrom: 1.0,
                gradientTo: 0.0,
              ),
            ),
            Visibility(
              visible: _animationController.value <= 0.5,
              // visible: true,
              child: Transform.rotate(
                angle: _animationController.evalDouble(
                  to: math.pi * 0.06,
                  begin: 0.48,
                  end: 0.5,
                ),
                child: _Arc.draw(
                  color: color,
                  size: size,
                  strokeWidth: strokeWidth,
                  startAngle: -math.pi / 2,
                  endAngle: _animationController.evalDouble(
                    from: math.pi / (size * size),
                    to: 1.94 * math.pi,
                    begin: 0.05,
                    end: 0.48,
                    curve: Curves.easeOutSine,
                  ),
                  gradientFrom: 1.0,
                  gradientTo: 0.0,
                ),
              ),
            ),
            Visibility(
              visible: _animationController.value >= 0.5,
              child: _Arc.draw(
                color: color,
                size: size,
                strokeWidth: strokeWidth,
                startAngle: -math.pi / 2,
                endAngle: _animationController.evalDouble(
                  from: -1.94 * math.pi,
                  to: math.pi / (size * size),
                  begin: 0.5,
                  end: 0.95,
                  curve: Curves.easeOutSine,
                ),
                gradientFrom: 1.0,
                gradientTo: 0.0,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}

class _Arc extends CustomPainter {
  const _Arc._(
    this._color,
    this._strokeWidth,
    this._startAngle,
    this._sweepAngle,
  );

  final Color _color;
  final double _strokeWidth;
  final double _sweepAngle;
  final double _startAngle;

  static Widget draw({
    required Color color,
    required double size,
    required double strokeWidth,
    required double startAngle,
    required double endAngle,
    required double gradientFrom,
    required double gradientTo,
  }) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(
      painter: _Arc._(color, strokeWidth, startAngle, endAngle),
    ),
  );

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.height / 2,
    );

    final Paint paint = Paint()
      ..color = _color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = _strokeWidth;

    canvas.drawArc(rect, _startAngle, _sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

extension _LoadingAnimationControllerX on AnimationController {
  T eval<T>(Tween<T> tween, {Curve curve = Curves.linear}) =>
      tween.transform(curve.transform(value));

  double evalDouble({
    double from = 0,
    double to = 1,
    double begin = 0,
    double end = 1,
    Curve curve = Curves.linear,
  }) {
    return eval(
      Tween<double>(begin: from, end: to),
      curve: Interval(begin, end, curve: curve),
    );
  }
}

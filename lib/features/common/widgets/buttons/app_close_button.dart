import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/features/common/widgets/animations/scalable_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppCloseButton extends StatelessWidget {
  const AppCloseButton({
    Alignment alignment = Alignment.centerRight,
    Color backgroundColor = AppColors.backgroundFirst,
    VoidCallback? onTap,
    super.key,
  }) : _alignment = alignment,
       _backgroundColor = backgroundColor,
       _onTap = onTap;

  final Alignment _alignment;
  final Color _backgroundColor;

  final VoidCallback? _onTap;

  void _onTapClose(BuildContext context) {
    if (_onTap == null) {
      context.router.maybePop();

      return;
    }

    _onTap();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: _alignment,
      child: ScalableTap(
        onTap: () => _onTapClose(context),
        child: SizedBox.square(
          dimension: 35.w,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _backgroundColor,
              borderRadius: .circular(13.r),
            ),
            child: Center(child: Icon(Icons.close, size: 18.w)),
          ),
        ),
      ),
    );
  }
}

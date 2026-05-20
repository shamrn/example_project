import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/widgets/animations/animated_fade.dart';
import 'package:example_project/features/common/widgets/animations/scalable_tap.dart';
import 'package:example_project/features/common/widgets/loading_indicators/app_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OutlinedSolidButton extends StatelessWidget {
  const OutlinedSolidButton({
    required VoidCallback onTap,
    required String title,
    OutlinedSolidButtonColorScheme colorScheme =
        OutlinedSolidButtonColorScheme.dark,
    bool isEnabled = true,
    bool isLoading = false,
    double? fontSize,
    double? borderRadius,
    double? height,
    double? loaderSize,
    String? svgAsset,
    super.key,
  }) : _onTap = onTap,
       _title = title,
       _colorScheme = colorScheme,
       _isEnabled = isEnabled,
       _isLoading = isLoading,
       _fontSize = fontSize,
       _borderRadius = borderRadius,
       _height = height,
       _loaderSize = loaderSize,
       _svgAsset = svgAsset;

  final VoidCallback _onTap;
  final String _title;
  final OutlinedSolidButtonColorScheme _colorScheme;
  final bool _isEnabled;
  final bool _isLoading;
  final double? _fontSize;
  final double? _borderRadius;
  final double? _height;
  final double? _loaderSize;
  final String? _svgAsset;

  bool get _isTapEnabled => _isEnabled && !_isLoading;

  @override
  Widget build(BuildContext context) {
    return ScalableTap(
      onTap: _isTapEnabled ? _onTap : null,
      child: AnimatedOpacity(
        opacity: _isEnabled ? 1 : 0.6,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
        child: SizedBox(
          height: _height ?? AppSizes.outlinedSolidButtonHeight,
          width: MediaQuery.widthOf(context),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 480),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: _colorScheme.backgroundColor,
              borderRadius: BorderRadius.circular(
                _borderRadius ?? AppSizes.outlinedSolidButtonBorderRadius,
              ),
              border: _colorScheme.border,
            ),
            child: AnimatedFade(
              fadeState: _isLoading
                  ? AnimatedFadeState.showFirst
                  : AnimatedFadeState.showSecond,
              firstChild: Center(
                child: AppLoadingIndicator(
                  color: _colorScheme.textColor,
                  size: _loaderSize,
                ),
              ),
              secondChild: _Title(
                title: _title,
                textColor: _colorScheme.textColor,
                fontSize: _fontSize,
                svgAsset: _svgAsset,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    required String title,
    required Color textColor,
    double? fontSize,
    String? svgAsset,
  }) : _title = title,
       _textColor = textColor,
       _fontSize = fontSize,
       _svgAsset = svgAsset;

  final String _title;
  final Color _textColor;
  final double? _fontSize;
  final String? _svgAsset;

  Duration get _animationDuration => const Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedDefaultTextStyle(
          duration: _animationDuration,
          style: AppTextStyles.notoSansDspBold.copyWith(
            color: _textColor,
            fontSize: _fontSize ?? 16.sp,
          ),
          child: Text(_title),
        ),
        if (_svgAsset != null) ...[
          SizedBox(width: 6.w),
          TweenAnimationBuilder<Color?>(
            tween: ColorTween(begin: _textColor, end: _textColor),
            duration: _animationDuration,
            builder: (_, color, _) {
              return SvgPicture.asset(
                _svgAsset,
                width: 24.w,
                height: 24.w,
                colorFilter: ColorFilter.mode(
                  color ?? _textColor,
                  BlendMode.srcIn,
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}

enum OutlinedSolidButtonColorScheme {
  dark,
  light;

  Color get backgroundColor {
    return [AppColors.primary, AppColors.backgroundSecond][index];
  }

  Color get textColor {
    return [AppColors.white, AppColors.textFirst][index];
  }

  BoxBorder? get border {
    return [
      null,
      Border.all(color: AppColors.grey.withValues(alpha: 0.70), width: 1.w),
    ][index];
  }
}

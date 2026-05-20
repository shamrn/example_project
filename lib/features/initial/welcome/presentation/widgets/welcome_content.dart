import 'package:example_project/common/ui/app_assets.dart';
import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class WelcomeContent extends StatelessWidget {
  const WelcomeContent({required VoidCallback onStartTap, super.key})
    : _onStartTap = onStartTap;

  final VoidCallback _onStartTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.baseHorizontalPadding,
        ),
        child: Column(
          children: [
            const Spacer(),
            const _WelcomeAnimationSection(),
            SizedBox(height: 28.h),
            Text(
              context.locale.welcomeTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.notoSansDspBold.copyWith(
                fontSize: 34.sp,
                color: AppColors.textFirst,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              context.locale.welcomeDescription,
              textAlign: TextAlign.center,
              style: AppTextStyles.notoSansDspRegular.copyWith(
                fontSize: 17.sp,
                color: AppColors.textSecond,
              ),
            ),
            const Spacer(),
            OutlinedSolidButton(
              title: context.locale.welcomeButtonStart,
              onTap: _onStartTap,
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

class _WelcomeAnimationSection extends StatelessWidget {
  const _WelcomeAnimationSection();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 310.w,
      height: 310.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 18.h,
            left: 18.w,
            right: 18.w,
            bottom: 18.h,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            top: 46.h,
            right: 26.w,
            child: const _WelcomeAccentDot(size: 18),
          ),
          Positioned(
            left: 18.w,
            bottom: 58.h,
            child: const _WelcomeAccentDot(size: 12),
          ),
          Positioned(right: 0.w, bottom: 0.h, child: const _WelcomePawBadge()),
          SizedBox(
            width: 280.w,
            height: 280.w,
            child: Lottie.asset(
              AppAssets.welcomeDogAnimation,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const _WelcomeFallbackIcon(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomeAccentDot extends StatelessWidget {
  const _WelcomeAccentDot({required double size}) : _size = size;

  final double _size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _size.w,
      height: _size.w,
      child: const DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.accent,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _WelcomePawBadge extends StatelessWidget {
  const _WelcomePawBadge();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46.w,
      height: 46.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.accent,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.3),
              blurRadius: 18.r,
              offset: Offset(0, 8.h),
            ),
          ],
        ),
        child: Icon(Icons.pets_rounded, size: 24.r, color: AppColors.white),
      ),
    );
  }
}

class _WelcomeFallbackIcon extends StatelessWidget {
  const _WelcomeFallbackIcon();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.backgroundSecond,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.pets_rounded, size: 120.r, color: AppColors.accent),
    );
  }
}

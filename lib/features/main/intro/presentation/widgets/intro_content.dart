import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IntroContent extends StatelessWidget {
  const IntroContent({required VoidCallback onStartQuestionnaireTap, super.key})
    : _onStartQuestionnaireTap = onStartQuestionnaireTap;

  final VoidCallback _onStartQuestionnaireTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.baseHorizontalPadding,
        ),
        child: Column(
          children: [
            SizedBox(height: 24.h),
            const _IntroHeaderIcon(),
            SizedBox(height: 26.h),
            Text(
              context.locale.introTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.notoSansDspBold.copyWith(
                fontSize: 30.sp,
                color: AppColors.textFirst,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              context.locale.introDescription,
              textAlign: TextAlign.center,
              style: AppTextStyles.notoSansDspRegular.copyWith(
                fontSize: 15.sp,
                color: AppColors.textSecond,
              ),
            ),
            SizedBox(height: 22.h),
            _IntroPoint(title: context.locale.introFirstPoint),
            SizedBox(height: 10.h),
            _IntroPoint(title: context.locale.introSecondPoint),
            SizedBox(height: 10.h),
            _IntroPoint(title: context.locale.introThirdPoint),
            const Spacer(),
            OutlinedSolidButton(
              title: context.locale.introButtonStart,
              onTap: _onStartQuestionnaireTap,
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

class _IntroHeaderIcon extends StatelessWidget {
  const _IntroHeaderIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 136.w,
      height: 136.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.backgroundSecond,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowGrey.withValues(alpha: 0.2),
              blurRadius: 24.r,
              offset: Offset(0, 10.h),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.manage_search_rounded,
              size: 66.r,
              color: AppColors.primary,
            ),
            Positioned(
              right: 28.w,
              bottom: 30.h,
              child: SizedBox(
                width: 34.w,
                height: 34.w,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.pets_rounded,
                    size: 19,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPoint extends StatelessWidget {
  const _IntroPoint({required String title}) : _title = title;

  final String _title;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.backgroundSecond,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowGrey.withValues(alpha: 0.18),
            blurRadius: 16.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            SizedBox(
              width: 28.w,
              height: 28.w,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 18,
                  color: AppColors.white,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                _title,
                style: AppTextStyles.notoSansDspMedium.copyWith(
                  fontSize: 15.sp,
                  color: AppColors.textFirst,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

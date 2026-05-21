import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:example_project/features/main/result/presentation/models/result_refusal_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultRefusalContent extends StatelessWidget {
  const ResultRefusalContent({
    required ResultRefusalUi refusal,
    required VoidCallback onRestartTap,
    super.key,
  }) : _refusal = refusal,
       _onRestartTap = onRestartTap;

  final ResultRefusalUi _refusal;
  final VoidCallback _onRestartTap;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSizes.baseHorizontalPadding,
        padding.top + 24.h,
        AppSizes.baseHorizontalPadding,
        padding.bottom + 24.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 28.h),
          Center(
            child: SizedBox(
              width: 104.w,
              height: 104.w,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.yellow.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info_rounded,
                  size: 48.r,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          SizedBox(height: 28.h),
          Text(
            context.locale.resultRefusalTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.notoSansDspBold.copyWith(
              fontSize: 30.sp,
              color: AppColors.textFirst,
            ),
          ),
          SizedBox(height: 18.h),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.backgroundSecond,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowGrey.withValues(alpha: 0.18),
                  blurRadius: 18.r,
                  offset: Offset(0, 8.h),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(18.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_refusal.title.isNotEmpty) ...[
                    Text(
                      _refusal.title,
                      style: AppTextStyles.notoSansDspBold.copyWith(
                        fontSize: 22.sp,
                        color: AppColors.textFirst,
                      ),
                    ),
                    SizedBox(height: 12.h),
                  ],
                  Text(
                    _refusal.description,
                    style: AppTextStyles.notoSansDspRegular.copyWith(
                      fontSize: 15.sp,
                      height: 1.35,
                      color: AppColors.textSecond,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          OutlinedSolidButton(
            title: context.locale.resultRefusalButton,
            onTap: _onRestartTap,
          ),
        ],
      ),
    );
  }
}

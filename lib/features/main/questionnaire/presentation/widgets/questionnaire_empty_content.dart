import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireEmptyContent extends StatelessWidget {
  const QuestionnaireEmptyContent({required VoidCallback onRetryTap, super.key})
    : _onRetryTap = onRetryTap;

  final VoidCallback _onRetryTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.baseHorizontalPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 92.w,
            height: 92.w,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.backgroundSecond,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_rounded,
                color: AppColors.accent,
                size: 42,
              ),
            ),
          ),
          SizedBox(height: 22.h),
          Text(
            context.locale.questionnaireEmptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.notoSansDspBold.copyWith(fontSize: 26.sp),
          ),
          SizedBox(height: 10.h),
          Text(
            context.locale.questionnaireEmptyDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.notoSansDspRegular.copyWith(
              fontSize: 15.sp,
              color: AppColors.textSecond,
            ),
          ),
          SizedBox(height: 28.h),
          OutlinedSolidButton(
            title: context.locale.questionnaireButtonRetry,
            onTap: _onRetryTap,
          ),
        ],
      ),
    );
  }
}

import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireCompletedView extends StatelessWidget {
  const QuestionnaireCompletedView({
    required VoidCallback onResultTap,
    super.key,
  }) : _onResultTap = onResultTap;

  final VoidCallback _onResultTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.baseHorizontalPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 104.w,
            height: 104.w,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.accent,
                size: 46,
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            context.locale.questionnaireCompletedTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.notoSansDspBold.copyWith(fontSize: 28.sp),
          ),
          SizedBox(height: 10.h),
          Text(
            context.locale.questionnaireCompletedDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.notoSansDspRegular.copyWith(
              fontSize: 15.sp,
              color: AppColors.textSecond,
            ),
          ),
          SizedBox(height: 28.h),
          OutlinedSolidButton(
            title: context.locale.questionnaireCompletedResultButton,
            onTap: _onResultTap,
          ),
        ],
      ),
    );
  }
}

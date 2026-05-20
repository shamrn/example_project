import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_progress_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireProgressBar extends StatelessWidget {
  const QuestionnaireProgressBar({
    required QuestionnaireProgressUi progress,
    super.key,
  }) : _progress = progress;

  final QuestionnaireProgressUi _progress;

  @override
  Widget build(BuildContext context) {
    final progressValue = (_progress.progressPercent.clamp(0, 100)) / 100;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.backgroundSecond,
        borderRadius: BorderRadius.circular(22.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(14.r),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  context.locale.questionnaireQuestionCounter(
                    _progress.answeredQuestionsCount,
                    _progress.totalQuestionsCount,
                  ),
                  style: AppTextStyles.notoSansDspMedium.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.textSecond,
                  ),
                ),
                const Spacer(),
                Text(
                  context.locale.questionnaireProgressValue(
                    _progress.progressPercent,
                  ),
                  style: AppTextStyles.notoSansDspSemiBold.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: LinearProgressIndicator(
                minHeight: 9.h,
                value: progressValue,
                backgroundColor: AppColors.grey,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

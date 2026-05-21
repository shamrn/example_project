import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/main/result/presentation/models/result_recommendation_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultRecommendationCard extends StatelessWidget {
  const ResultRecommendationCard({
    required ResultRecommendationUi recommendation,
    super.key,
  }) : _recommendation = recommendation;

  final ResultRecommendationUi _recommendation;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_recommendation.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(18.r),
                child: Image.network(
                  _recommendation.imageUrl!,
                  width: double.infinity,
                  height: _recommendation.isMain ? 210.h : 140.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const _ResultImageFallback(),
                ),
              )
            else
              const _ResultImageFallback(),
            SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _recommendation.title,
                    style: AppTextStyles.notoSansDspBold.copyWith(
                      fontSize: _recommendation.isMain ? 24.sp : 19.sp,
                      color: AppColors.textFirst,
                    ),
                  ),
                ),
                if (_recommendation.score != null)
                  _ResultScoreBadge(score: _recommendation.score!),
              ],
            ),
            if (_recommendation.summary != null) ...[
              SizedBox(height: 8.h),
              Text(
                _recommendation.summary!,
                style: AppTextStyles.notoSansDspRegular.copyWith(
                  fontSize: 15.sp,
                  color: AppColors.textSecond,
                ),
              ),
            ],
            if (_recommendation.note != null) ...[
              SizedBox(height: 8.h),
              Text(
                _recommendation.note!,
                style: AppTextStyles.notoSansDspMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.textGreen,
                ),
              ),
            ],
            if (_recommendation.highlights.isNotEmpty) ...[
              SizedBox(height: 12.h),
              ..._recommendation.highlights
                  .take(3)
                  .map(
                    (highlight) => Padding(
                      padding: EdgeInsets.only(bottom: 6.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 18.r,
                            color: AppColors.accent,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              highlight,
                              style: AppTextStyles.notoSansDspRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.textFirst,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultScoreBadge extends StatelessWidget {
  const _ResultScoreBadge({required int score}) : _score = score;

  final int _score;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        child: Text(
          context.locale.resultScoreValue(_score),
          style: AppTextStyles.notoSansDspBold.copyWith(
            fontSize: 14.sp,
            color: AppColors.accent,
          ),
        ),
      ),
    );
  }
}

class _ResultImageFallback extends StatelessWidget {
  const _ResultImageFallback();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 160.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Icon(Icons.pets_rounded, size: 64.r, color: AppColors.accent),
      ),
    );
  }
}

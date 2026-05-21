import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_cubit.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_state.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_empty_content.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_recommendation_card.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_refusal_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultContent extends StatelessWidget {
  const ResultContent({required ResultCubit bloc, super.key}) : _bloc = bloc;

  final ResultCubit _bloc;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ResultCubit, ResultState, ResultState>(
      selector: (state) => state,
      builder: (_, state) {
        final refusal = state.refusal;
        final mainRecommendation = state.mainRecommendation;

        if (refusal != null) {
          return ResultRefusalContent(
            refusal: refusal,
            onRestartTap: _bloc.restartQuestionnaire,
          );
        }

        if (mainRecommendation == null) {
          return ResultEmptyContent(onRetryTap: _bloc.load);
        }

        final padding = MediaQuery.paddingOf(context);

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSizes.baseHorizontalPadding,
            padding.top + 18.h,
            AppSizes.baseHorizontalPadding,
            padding.bottom + 24.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.locale.resultTitle,
                style: AppTextStyles.notoSansDspBold.copyWith(
                  fontSize: 30.sp,
                  color: AppColors.textFirst,
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                context.locale.resultMainRecommendationTitle,
                style: AppTextStyles.notoSansDspSemiBold.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.textFirst,
                ),
              ),
              SizedBox(height: 12.h),
              ResultRecommendationCard(recommendation: mainRecommendation),
              if (state.alternatives.isNotEmpty) ...[
                SizedBox(height: 28.h),
                Text(
                  context.locale.resultAlternativesTitle,
                  style: AppTextStyles.notoSansDspSemiBold.copyWith(
                    fontSize: 18.sp,
                    color: AppColors.textFirst,
                  ),
                ),
                SizedBox(height: 12.h),
                ...state.alternatives.map(
                  (recommendation) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: ResultRecommendationCard(
                      recommendation: recommendation,
                    ),
                  ),
                ),
              ],
              SizedBox(height: 12.h),
              OutlinedSolidButton(
                title: context.locale.resultRestartButton,
                onTap: _bloc.restartQuestionnaire,
              ),
            ],
          ),
        );
      },
    );
  }
}

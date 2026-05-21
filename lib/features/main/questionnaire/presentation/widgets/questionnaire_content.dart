import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/buttons/outlined_solid_button.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_type.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_cubit.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_state.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_submit_action.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_completed_view.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_dynamic_options_section.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_empty_content.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_options_section.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireContent extends StatelessWidget {
  const QuestionnaireContent({required QuestionnaireCubit bloc, super.key})
    : _bloc = bloc;

  final QuestionnaireCubit _bloc;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child:
          BlocSelector<
            QuestionnaireCubit,
            QuestionnaireState,
            ({bool isCompleted})
          >(
            selector: (state) => (isCompleted: state.isCompleted),
            builder: (_, state) {
              if (state.isCompleted) {
                return QuestionnaireCompletedView(
                  onResultTap: _bloc.openResult,
                );
              }

              return _QuestionnaireBody(bloc: _bloc);
            },
          ),
    );
  }
}

class _QuestionnaireBody extends StatelessWidget {
  const _QuestionnaireBody({required QuestionnaireCubit bloc}) : _bloc = bloc;

  final QuestionnaireCubit _bloc;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.baseHorizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12.h),
          const _QuestionnaireHeader(),
          SizedBox(height: 22.h),
          const _ProgressSection(),
          SizedBox(height: 22.h),
          Expanded(child: _QuestionSection(bloc: _bloc)),
          SizedBox(height: 16.h),
          _BottomButtons(bloc: _bloc),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}

class _QuestionnaireHeader extends StatelessWidget {
  const _QuestionnaireHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 46.w,
          height: 46.w,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.backgroundSecond,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.pets_rounded, color: AppColors.accent),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            context.locale.questionnaireTopBarTitle,
            style: AppTextStyles.notoSansDspBold.copyWith(fontSize: 24.sp),
          ),
        ),
      ],
    );
  }
}

class _ProgressSection extends StatelessWidget {
  const _ProgressSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      QuestionnaireCubit,
      QuestionnaireState,
      QuestionnaireState
    >(
      selector: (state) => state,
      builder: (_, state) {
        final progress = state.progress;

        if (progress == null) {
          return const SizedBox.shrink();
        }

        return QuestionnaireProgressBar(progress: progress);
      },
    );
  }
}

class _QuestionSection extends StatelessWidget {
  const _QuestionSection({required QuestionnaireCubit bloc}) : _bloc = bloc;

  final QuestionnaireCubit _bloc;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      QuestionnaireCubit,
      QuestionnaireState,
      QuestionnaireState
    >(
      selector: (state) => state,
      builder: (_, state) {
        final question = state.question;

        if (question == null) {
          return QuestionnaireEmptyContent(onRetryTap: _bloc.retry);
        }

        return IgnorePointer(
          ignoring: state.isSubmitLoading,
          child: Opacity(
            opacity: state.isSubmitLoading ? 0.72 : 1,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.backgroundSecond,
                      borderRadius: BorderRadius.circular(28.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowGrey.withValues(alpha: 0.18),
                          blurRadius: 22.r,
                          offset: Offset(0, 8.h),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(18.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            question.title,
                            style: AppTextStyles.notoSansDspBold.copyWith(
                              fontSize: 24.sp,
                              color: AppColors.textFirst,
                            ),
                          ),
                          if (question.helpText != null) ...[
                            SizedBox(height: 10.h),
                            Text(
                              question.helpText!,
                              style: AppTextStyles.notoSansDspRegular.copyWith(
                                fontSize: 15.sp,
                                color: AppColors.textSecond,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  switch (question.type) {
                    QuestionnaireQuestionType.singleChoice =>
                      QuestionnaireOptionsSection(
                        options: question.options,
                        selectedOptionIds: state.selectedOptionIds,
                        isMultiple: false,
                        onOptionTap: _bloc.selectSingleOption,
                      ),
                    QuestionnaireQuestionType.multipleChoice =>
                      QuestionnaireOptionsSection(
                        options: question.options,
                        selectedOptionIds: state.selectedOptionIds,
                        isMultiple: true,
                        onOptionTap: _bloc.toggleMultipleOption,
                      ),
                    QuestionnaireQuestionType.dynamicOptions =>
                      QuestionnaireDynamicOptionsSection(
                        options: state.dynamicOptions,
                        selectedOption: state.selectedDynamicOption,
                        isLoading: state.isDynamicOptionsLoading,
                        onQueryChanged: _bloc.searchDynamicOptions,
                        onOptionTap: _bloc.selectDynamicOption,
                      ),
                  },
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BottomButtons extends StatelessWidget {
  const _BottomButtons({required QuestionnaireCubit bloc}) : _bloc = bloc;

  final QuestionnaireCubit _bloc;

  void _onSendAnswerTap() {
    _bloc.sendAnswer();
  }

  void _onSkipQuestionTap() {
    _bloc.skipQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      QuestionnaireCubit,
      QuestionnaireState,
      ({
        bool isSubmitLoading,
        bool isAnswerSelected,
        bool isAnswerLoading,
        bool isSkipLoading,
      })
    >(
      selector: (state) => (
        isSubmitLoading: state.isSubmitLoading,
        isAnswerSelected: state.isAnswerSelected,
        isAnswerLoading: state.submitAction == QuestionnaireSubmitAction.answer,
        isSkipLoading: state.submitAction == QuestionnaireSubmitAction.skip,
      ),
      builder: (_, state) {
        final isNextEnabled = state.isAnswerSelected && !state.isSubmitLoading;

        return Row(
          children: [
            Expanded(
              flex: 7,
              child: SizedBox(
                height: 46.h,
                child: Opacity(
                  opacity: state.isSkipLoading ? 0.45 : 1,
                  child: OutlinedSolidButton(
                    title: context.locale.questionnaireButtonNext,
                    loaderSize: 20.w,
                    isEnabled: isNextEnabled,
                    isLoading: state.isAnswerLoading,
                    onTap: _onSendAnswerTap,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 5,
              child: SizedBox(
                height: 46.h,
                child: IgnorePointer(
                  ignoring: state.isSubmitLoading,
                  child: Opacity(
                    opacity: state.isAnswerLoading ? 0.45 : 1,
                    child: OutlinedSolidButton(
                      title: context.locale.questionnaireButtonSkip,
                      loaderSize: 20.w,
                      isLoading: state.isSkipLoading,
                      colorScheme: OutlinedSolidButtonColorScheme.light,
                      onTap: _onSkipQuestionTap,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

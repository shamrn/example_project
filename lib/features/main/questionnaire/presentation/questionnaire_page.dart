import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/bloc/state_with_bloc_and_effects.dart';
import 'package:example_project/common/routing/app_router.gr.dart';
import 'package:example_project/features/common/extensions/bottom_flash_bar_extension.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/animations/animated_fade.dart';
import 'package:example_project/features/main/common/arguments/questionnaire_page_arguments.dart';
import 'package:example_project/features/main/common/arguments/result_page_arguments.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_cubit.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_effect.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_state.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_content.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_empty_content.dart';
import 'package:example_project/features/main/questionnaire/presentation/widgets/questionnaire_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class QuestionnairePage extends StatefulWidget {
  const QuestionnairePage({QuestionnairePageArguments? arguments, super.key})
    : _arguments = arguments;

  final QuestionnairePageArguments? _arguments;

  @override
  State<QuestionnairePage> createState() =>
      // ignore: no_logic_in_create_state
      _QuestionnairePageState(_arguments);
}

class _QuestionnairePageState
    extends
        StateWithBlocAndEffects<
          QuestionnaireCubit,
          QuestionnaireState,
          QuestionnaireEffect,
          QuestionnairePage
        > {
  _QuestionnairePageState(QuestionnairePageArguments? arguments)
    : super(paramBloc: arguments);

  @override
  void onEffect(BuildContext context, QuestionnaireEffect effect) =>
      switch (effect) {
        UnknownError() => context.bottomFlashBars.showUnknownError(),
        ServerError(:final message) => context.bottomFlashBars.showServerError(
          message,
        ),
        NoInternetError() => context.bottomFlashBars.showServerError(
          context.locale.questionnaireNoInternetErrorDescription,
        ),
        RequiredQuestion() => context.bottomFlashBars.showInfo(
          title: context.locale.questionnaireRequiredQuestionLabel,
          description: context.locale.questionnaireRequiredQuestionDescription,
        ),
        OpenResult(:final userId) => context.router.replace(
          ResultRoute(arguments: ResultPageArguments(userId: userId)),
        ),
      };

  void _onTapRetry() {
    bloc.retry();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child:
          BlocSelector<
            QuestionnaireCubit,
            QuestionnaireState,
            ({bool isLoading, bool isEmpty})
          >(
            selector: (state) =>
                (isLoading: state.isLoading, isEmpty: state.isEmpty),
            builder: (_, state) => Scaffold(
              body: AnimatedFade(
                fadeState: state.isLoading
                    ? AnimatedFadeState.showFirst
                    : AnimatedFadeState.showSecond,
                firstChild: const QuestionnaireLoading(),
                secondChild: state.isEmpty
                    ? QuestionnaireEmptyContent(onRetryTap: _onTapRetry)
                    : QuestionnaireContent(bloc: bloc),
              ),
            ),
          ),
    );
  }
}

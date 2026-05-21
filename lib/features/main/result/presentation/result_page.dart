import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/bloc/state_with_bloc_and_effects.dart';
import 'package:example_project/common/routing/app_router.gr.dart';
import 'package:example_project/features/common/extensions/bottom_flash_bar_extension.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/animations/animated_fade.dart';
import 'package:example_project/features/main/common/arguments/questionnaire_page_arguments.dart';
import 'package:example_project/features/main/common/arguments/result_page_arguments.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_cubit.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_effect.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_state.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_content.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_empty_content.dart';
import 'package:example_project/features/main/result/presentation/widgets/result_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ResultPage extends StatefulWidget {
  const ResultPage({required ResultPageArguments arguments, super.key})
    : _arguments = arguments;

  final ResultPageArguments _arguments;

  @override
  State<ResultPage> createState() =>
      // ignore: no_logic_in_create_state
      _ResultPageState(_arguments);
}

class _ResultPageState
    extends
        StateWithBlocAndEffects<
          ResultCubit,
          ResultState,
          ResultEffect,
          ResultPage
        > {
  _ResultPageState(ResultPageArguments arguments) : super(paramBloc: arguments);

  @override
  void onEffect(BuildContext context, ResultEffect effect) => switch (effect) {
    UnknownError() => context.bottomFlashBars.showUnknownError(),
    ServerError(:final message) => context.bottomFlashBars.showServerError(
      message,
    ),
    NoInternetError() => context.bottomFlashBars.showServerError(
      context.locale.questionnaireNoInternetErrorDescription,
    ),
    RestartQuestionnaire() => context.router.replace(
      QuestionnaireRoute(
        arguments: const QuestionnairePageArguments(forceRestart: true),
      ),
    ),
  };

  void _onTapRetry() {
    bloc.load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child:
          BlocSelector<
            ResultCubit,
            ResultState,
            ({bool isLoading, bool isEmpty})
          >(
            selector: (state) =>
                (isLoading: state.isLoading, isEmpty: state.isEmpty),
            builder: (_, state) => Scaffold(
              body: AnimatedFade(
                fadeState: state.isLoading
                    ? AnimatedFadeState.showFirst
                    : AnimatedFadeState.showSecond,
                firstChild: const ResultLoading(),
                secondChild: state.isEmpty
                    ? ResultEmptyContent(onRetryTap: _onTapRetry)
                    : ResultContent(bloc: bloc),
              ),
            ),
          ),
    );
  }
}

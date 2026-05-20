import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/routing/app_router.gr.dart';
import 'package:example_project/features/main/intro/presentation/widgets/intro_content.dart';
import 'package:flutter/material.dart';

@RoutePage()
class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  void _onStartQuestionnaireTap(BuildContext context) {
    context.router.replace(const QuestionnaireRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroContent(
        onStartQuestionnaireTap: () => _onStartQuestionnaireTap(context),
      ),
    );
  }
}

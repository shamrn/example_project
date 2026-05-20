import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/routing/app_router.gr.dart';
import 'package:example_project/features/initial/welcome/presentation/widgets/welcome_content.dart';
import 'package:flutter/material.dart';

@RoutePage()
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  void _onStartTap(BuildContext context) {
    context.router.replace(const IntroRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WelcomeContent(onStartTap: () => _onStartTap(context)),
    );
  }
}

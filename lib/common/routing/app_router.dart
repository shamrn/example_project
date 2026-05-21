import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/routing/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: WelcomeRoute.page, initial: true),
    AutoRoute(page: IntroRoute.page),
    AutoRoute(page: QuestionnaireRoute.page),
    AutoRoute(page: ResultRoute.page),
  ];
}

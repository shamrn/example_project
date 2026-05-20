import 'package:example_project/common/di/injector_initializer.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> initDependencies() async {
  await getIt.init();
  await getIt.allReady();
}

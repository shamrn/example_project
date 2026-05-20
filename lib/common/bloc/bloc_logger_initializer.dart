import 'package:example_project/common/bloc/bloc_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void initBlocLogger() {
  Bloc.observer = BlocLogger();
}

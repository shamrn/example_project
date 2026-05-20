import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseCubit<State> extends Cubit<State> {
  BaseCubit(super.initialState) {
    onInit();
  }

  Future<void> onInit() async {}

  void safeEmit(State state) {
    if (!isClosed) {
      emit(state);
    }
  }
}

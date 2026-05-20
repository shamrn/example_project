import 'dart:async';

import 'package:example_project/common/bloc/base_cubit.dart';

abstract class BaseCubitWithEffects<S, E> extends BaseCubit<S> {
  BaseCubitWithEffects(super.initialState)
    : _effectsController = StreamController<E>.broadcast();

  final StreamController<E> _effectsController;

  Stream<E> get effects => _effectsController.stream;

  @override
  Future<void> close() async {
    await _effectsController.close();

    return super.close();
  }

  void emitEffect(E effect) {
    if (_effectsController.isClosed) return;

    _effectsController.add(effect);
  }
}

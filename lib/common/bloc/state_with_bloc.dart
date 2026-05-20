import 'package:example_project/common/di/injector_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class StateWithBloc<B extends BlocBase<S>, S, P extends StatefulWidget>
    extends State<P> {
  StateWithBloc({Object? paramBloc}) : _paramBloc = paramBloc;

  final Object? _paramBloc;

  late final B bloc;

  @protected
  bool get shouldCloseBloc => true;

  @override
  void initState() {
    super.initState();

    bloc = getIt<B>(param1: _paramBloc);
  }

  @override
  void dispose() {
    if (shouldCloseBloc && !bloc.isClosed) {
      bloc.close();
    }

    super.dispose();
  }
}

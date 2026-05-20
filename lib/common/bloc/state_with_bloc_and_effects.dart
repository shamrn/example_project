import 'dart:async';

import 'package:example_project/common/bloc/base_cubit_with_effects.dart';
import 'package:example_project/common/bloc/state_with_bloc.dart';
import 'package:flutter/widgets.dart';

abstract class StateWithBlocAndEffects<
  C extends BaseCubitWithEffects<S, E>,
  S,
  E,
  W extends StatefulWidget
>
    extends StateWithBloc<C, S, W> {
  StateWithBlocAndEffects({super.paramBloc});

  late final StreamSubscription<E> _effectsSubscription;

  @override
  void initState() {
    super.initState();

    _effectsSubscription = bloc.effects.listen((effect) {
      if (mounted) onEffect(context, effect);
    });
  }

  @override
  void dispose() {
    _effectsSubscription.cancel();

    super.dispose();
  }

  void onEffect(BuildContext context, E effect);
}

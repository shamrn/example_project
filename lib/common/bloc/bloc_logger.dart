import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocLogger extends BlocObserver {
  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);

    if (kDebugMode) {
      debugPrint('===================================================');
      debugPrint('Bloc create');
      debugPrint('Bloc: $bloc');
      debugPrint('Bloc state: ${bloc.state}');
    }
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);

    if (kDebugMode) {
      debugPrint('===================================================');
      debugPrint('Bloc event');
      debugPrint('Bloc: $bloc');
      debugPrint('Bloc event: $event');
    }
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);

    if (kDebugMode) {
      debugPrint('===================================================');
      debugPrint('Bloc change');
      debugPrint('Bloc: $bloc');
      debugPrint('Bloc change: $change');
    }
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);

    if (kDebugMode) {
      debugPrint('===================================================');
      debugPrint('Bloc close');
      debugPrint('Bloc: $bloc');
    }
  }
}

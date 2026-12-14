import 'package:material_ui/material_ui.dart';
import 'package:bloc/bloc.dart';

class MyBlocObserver extends BlocObserver {
  @override

  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    debugPrint('onCreate -- cubit: ${bloc.runtimeType}');
  }
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    debugPrint('onEvent -- bloc: ${bloc.runtimeType}, event: $event');
  }

  @override

  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    debugPrint('onChange -- cubit: ${bloc.runtimeType}, change: $change');
  }
  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    debugPrint('onTransition -- bloc: ${bloc.runtimeType}, transition: $transition');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    debugPrint('onError -- cubit: ${bloc.runtimeType}, error: $error');
    super.onError(bloc, error, stackTrace);
  }

  // Was nested inside onError, so it was never an override and never ran.
  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    debugPrint('onClose -- cubit: ${bloc.runtimeType}');
  }
}
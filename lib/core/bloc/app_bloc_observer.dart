import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

class AppBlocObserver extends BlocObserver {
  final Logger logger;

  AppBlocObserver(this.logger);

  @override
  void onCreate(BlocBase bloc) {
    logger.i('BLoC CREATED: ${bloc.runtimeType}');
    super.onCreate(bloc);
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    logger.d('BLoC EVENT: ${bloc.runtimeType} -> $event');
    super.onEvent(bloc, event);
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    logger.v('BLoC CHANGE: ${bloc.runtimeType} -> $change');
    super.onChange(bloc, change);
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    logger.i('BLoC TRANSITION: ${bloc.runtimeType} -> $transition');
    super.onTransition(bloc, transition);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    logger.e(
      'BLoC ERROR: ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    logger.w('BLoC CLOSED: ${bloc.runtimeType}');
    super.onClose(bloc);
  }
}
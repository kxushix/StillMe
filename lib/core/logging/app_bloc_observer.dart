import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';

typedef LogWriter = void Function(String message);

void _developerLog(String message) => developer.log(message);

/// Logs bloc activity in debug builds only.
///
/// States and errors can hold private usage data, so this observer logs
/// only the bloc and state types, never their contents.
class AppBlocObserver extends BlocObserver {
  const new({this.enabled = kDebugMode, this._write = _developerLog});

  final bool enabled;
  final LogWriter _write;

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (!enabled) return;
    _write(
      'onChange(${bloc.runtimeType}: '
      '${change.currentState.runtimeType} -> '
      '${change.nextState.runtimeType})',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    if (enabled) {
      _write('onError(${bloc.runtimeType}: ${error.runtimeType})\n$stackTrace');
    }
    super.onError(bloc, error, stackTrace);
  }
}

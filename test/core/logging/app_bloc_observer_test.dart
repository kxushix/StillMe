import 'package:bloc/bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stillme/core/logging/app_bloc_observer.dart';

class _PrivateState {
  const new(this.secret);

  final String secret;

  @override
  String toString() => 'PrivateState($secret)';
}

class _TestCubit extends Cubit<_PrivateState> {
  new() : super(const _PrivateState('instagram: 3h'));
}

void main() {
  // Tests run in debug mode, so `enabled` defaults to true here.
  group('AppBlocObserver', () {
    late List<String> logs;
    late _TestCubit cubit;

    setUp(() {
      logs = [];
      cubit = _TestCubit();
    });

    tearDown(() => cubit.close());

    const change = Change<_PrivateState>(
      currentState: _PrivateState('instagram: 3h'),
      nextState: _PrivateState('tiktok: 2h'),
    );

    test('logs state types but not state contents on change', () {
      AppBlocObserver(write: logs.add).onChange(cubit, change);

      expect(logs, hasLength(1));
      expect(logs.single, contains('_TestCubit'));
      expect(logs.single, contains('_PrivateState'));
      expect(logs.single, isNot(contains('instagram')));
      expect(logs.single, isNot(contains('tiktok')));
    });

    test('logs error type but not error message on error', () {
      AppBlocObserver(write: logs.add)
          .onError(cubit, StateError('user typed: secret'), StackTrace.empty);

      expect(logs.single, contains('StateError'));
      expect(logs.single, isNot(contains('secret')));
    });

    test('writes to the developer log by default', () {
      expect(
        () => const AppBlocObserver().onChange(cubit, change),
        returnsNormally,
      );
    });

    test('logs nothing when disabled', () {
      AppBlocObserver(enabled: false, write: logs.add)
        ..onChange(cubit, change)
        ..onError(cubit, StateError('x'), StackTrace.empty);

      expect(logs, isEmpty);
    });
  });
}

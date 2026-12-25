import 'package:flutter_test/flutter_test.dart';
import 'package:stillme/core/common/result.dart';
import 'package:stillme/core/errors/failures/failure.dart';

class _TestFailure extends Failure {
  const new() : super('private detail');
}

String _describe(Result<int> result) => switch (result) {
  Ok(:final value) => 'ok $value',
  Err(:final failure) => 'err ${failure.runtimeType}',
};

void main() {
  const failure = _TestFailure();

  group('Result', () {
    test('switch reaches the Ok case with the value', () {
      expect(_describe(const Ok(3)), 'ok 3');
    });

    test('switch reaches the Err case with the failure', () {
      expect(_describe(const Err(failure)), 'err _TestFailure');
    });

    test('Ok values with equal contents are equal', () {
      expect(const Ok(1), const Ok(1));
      expect(const Ok(1).hashCode, const Ok(1).hashCode);
      expect(const Ok(1), isNot(const Ok(2)));
    });

    test('Err values with the same failure are equal', () {
      expect(const Err<int>(failure), const Err<int>(failure));
      expect(
        const Err<int>(failure).hashCode,
        const Err<int>(failure).hashCode,
      );
    });

    test('Ok and Err are never equal', () {
      expect(const Ok<int>(1), isNot(const Err<int>(failure)));
    });

    test('toString of Err does not expose the failure message', () {
      expect(const Err<int>(failure).toString(), 'Err(_TestFailure)');
      expect(const Ok(1).toString(), 'Ok(1)');
    });
  });
}

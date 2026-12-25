import 'package:meta/meta.dart';
import 'package:stillme/core/errors/failures/failure.dart';

/// The outcome of an operation that can fail in an expected way.
///
/// Repositories return a [Result]. Callers handle both cases with a
/// `switch`, so the compiler reports a missing case:
///
/// ```dart
/// switch (await repository.loadSessions()) {
///   case Ok(:final value): emit(SessionsLoaded(value));
///   case Err(:final failure): emit(SessionsFailed(failure));
/// }
/// ```
@immutable
sealed class Result<T> {
  const new();
}

final class Ok<T> extends Result<T> {
  const new(this.value);

  final T value;

  @override
  bool operator ==(Object other) => other is Ok<T> && other.value == value;

  @override
  int get hashCode => Object.hash(Ok, value);

  @override
  String toString() => 'Ok($value)';
}

final class Err<T> extends Result<T> {
  const new(this.failure);

  final Failure failure;

  @override
  bool operator ==(Object other) => other is Err<T> && other.failure == failure;

  @override
  int get hashCode => Object.hash(Err, failure);

  @override
  String toString() => 'Err(${failure.runtimeType})';
}

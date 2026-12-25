/// Base type for exceptions thrown by the data layer.
class AppException implements Exception {
  const new(this.message);

  final String message;

  @override
  String toString() => 'AppException: $message';
}

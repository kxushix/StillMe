/// Base type for failures returned to the domain and presentation layers.
abstract class Failure {
  const new(this.message);

  final String message;
}

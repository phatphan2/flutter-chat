/// Result type — tránh dùng throw/catch trực tiếp trong domain layer
/// Inspired by Rust's Result&lt;T, E&gt;
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => switch (this) {
        Success(:final data) => data,
        Failure() => null,
      };

  Exception? get errorOrNull => switch (this) {
        Success() => null,
        Failure(:final error) => error,
      };

  /// Transform data nếu success
  Result<R> map<R>(R Function(T data) transform) => switch (this) {
        Success(:final data) => Success(transform(data)),
        Failure(:final error) => Failure(error),
      };

  /// FlatMap cho chaining
  Result<R> flatMap<R>(Result<R> Function(T data) transform) => switch (this) {
        Success(:final data) => transform(data),
        Failure(:final error) => Failure(error),
      };

  /// Handle cả 2 cases
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Exception error) onFailure,
  }) =>
      switch (this) {
        Success(:final data) => onSuccess(data),
        Failure(:final error) => onFailure(error),
      };
}

final class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

final class Failure<T> extends Result<T> {
  final Exception error;
  const Failure(this.error);
}

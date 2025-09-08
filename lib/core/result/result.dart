/// Resultado de operações que podem falhar
sealed class Result<T> {
  const Result();

  const factory Result.success(T data) = Success<T>;

  const factory Result.failure(String message, [Object? error]) = Failure<T>;

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => switch (this) {
    Success<T>(data: final data) => data,
    Failure<T>() => null,
  };

  String? get errorMessage => switch (this) {
    Success<T>() => null,
    Failure<T>(message: final message) => message,
  };

  Result<R> map<R>(R Function(T) transform) => switch (this) {
    Success<T>(data: final data) => Result.success(transform(data)),
    Failure<T>(message: final message, error: final error) => 
      Result.failure(message, error),
  };

  Result<T> onSuccess(void Function(T) action) {
    if (this is Success<T>) {
      action((this as Success<T>).data);
    }
    return this;
  }

  Result<T> onFailure(void Function(String, Object?) action) {
    if (this is Failure<T>) {
      final failure = this as Failure<T>;
      action(failure.message, failure.error);
    }
    return this;
  }
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;

  @override
  String toString() => 'Success($data)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Success<T> && other.data == data);

  @override
  int get hashCode => data.hashCode;
}

final class Failure<T> extends Result<T> {
  const Failure(this.message, [this.error]);
  final String message;
  final Object? error;

  @override
  String toString() => 'Failure($message${error != null ? ', $error' : ''})';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Failure<T> &&
          other.message == message &&
          other.error == error);

  @override
  int get hashCode => Object.hash(message, error);
}

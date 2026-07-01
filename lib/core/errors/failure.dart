import 'package:equatable/equatable.dart';

import '../response_wrapper/data_response.dart';

abstract class Failure extends Equatable {
  final int? code;
  final String message;
  final bool isRetryable;

  const Failure({this.message = '', this.code, this.isRetryable = false});

  @override
  List<Object?> get props => [message, code, isRetryable];
}

class ServerFailure extends Failure {
  static const String genericServerErrorMessage =
      'Something went wrong. Please try again.';

  const ServerFailure({super.code, String? message, super.isRetryable})
    : super(message: message ?? "");

  factory ServerFailure.fromResponse(
    ResponseWrapper<dynamic>? response, {
    required String fallbackMessage,
  }) {
    final statusCode = response?.statusCode;

    return ServerFailure(
      code: statusCode,
      message: statusCode != null && statusCode >= 500
          ? genericServerErrorMessage
          : response?.message ?? fallbackMessage,
      isRetryable: response?.isRetryable == true,
    );
  }
}

class ConnectionFailure extends Failure {
  const ConnectionFailure({String? message})
    : super(message: message ?? "No network");
}

class CacheFailure extends Failure {}

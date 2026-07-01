part of '../network/http_service.dart';

class AuthenticationException implements Exception {
  String? message;

  AuthenticationException(String? message) {
    message = message;
  }
}

class InactivatedException implements Exception {
  String? message;

  InactivatedException(String? message) {
    message = message;
  }
}

class SomeWentWrongException implements Exception {
  String? message;

  SomeWentWrongException(String? message) {
    message = message;
  }
}

class SubscriptionException implements Exception {
  String? message;

  SubscriptionException(String? message) {
    message = message;
  }
}
// Connecting timed out [0ms]

class ConnectingTimedOut implements Exception {
  String? message;

  ConnectingTimedOut(String? message) {
    message = message;
  }
}

abstract class RepoResponseStatus {
  static const bool error = false;
  static const int status = 1;
  static const bool success = true;
  static const int authentication = 401;
  // static const int subscriptionExpire = 0;
  static const int someWentWrong = 400;
  static const int notFoundException = 404;
}

dynamic responseChecker(Response<dynamic> response) {
  return (response.data.runtimeType == String)
      ? (jsonDecode(response.data))
      : (response.data);
}

ResponseWrapper<T> getSuccessResponseWrapper<T>(ResponseWrapper response) =>
    ResponseWrapper(
      success: response.success,
      data: response.data,
      statusCode: response.statusCode,
      message: response.message,
      isRetryable: response.isRetryable,
    );

ResponseWrapper<T> getFailedResponseWrapper<T>(dynamic e, {dynamic response}) {
  if (response is ResponseWrapper) {
    return ResponseWrapper(
      success: false,
      message: e.toString(),
      data: response.data,
      statusCode: response.statusCode,
      isRetryable: response.isRetryable,
    );
  }

  return ResponseWrapper(success: false, message: e.toString(), data: response);
}

class GeneralModel {
  String? message;
  bool? status;
  dynamic data;
  int? statusCode;
  String? token;

  GeneralModel({
    this.message,
    this.status,
    this.data,
    this.statusCode,
    this.token,
    // this.errors,
  });

  factory GeneralModel.fromJson(Map<String, dynamic> json) => GeneralModel(
    message: json['message'] as String?,
    statusCode: json['status_code'] as int?,
    status: json['status'] as bool?,
    token: json['token'] as String?,
    data: json['data'],
    // errors: json["errors"] == null ? null : Errors.fromJson(json["errors"]),
  );

  Map<String, dynamic> toJson() => {
    'message': message,
    'status': status,
    'data': data,
    'token': token,
    'statusCode': statusCode,
    // "errors": errors?.toJson(),
  };
}

String exceptionHandler({required Object e, required String functionName}) {
  if (e is AuthenticationException) {
    blocLog(
      msg: e.message ?? e.toString(),
      bloc: "AuthenticationException in =>$functionName",
    );
    return e.message ?? e.toString();
  } else if (e is SomeWentWrongException) {
    blocLog(
      msg: e.message ?? e.toString(),
      bloc: "SomeWentWrongException in ==>$functionName",
    );
    return e.message ?? e.toString();
  } else if (e is PlatformException) {
    blocLog(
      msg: e.message ?? e.toString(),
      bloc: "PlatformException in ==>$functionName",
    );
    return e.message ?? e.toString();
  } else if (e is ConnectingTimedOut) {
    blocLog(
      msg: e.message ?? e.toString(),
      bloc: "ConnectingTimedOut in ==>$functionName",
    );
    return e.message ?? e.toString();
  } else if (e is SubscriptionException) {
    blocLog(
      msg: e.message ?? e.toString(),
      bloc: "SubscriptionException in ==>$functionName",
    );
    return e.message ?? e.toString();
  } else if (e is SocketException) {
    blocLog(msg: e.message, bloc: "SocketException in ==>$functionName");
    return e.message;
  } else if (e.toString().toLowerCase().contains(
    "SocketException".toLowerCase(),
  )) {
    blocLog(
      msg: "Connection Timeout, Please Try Again",
      bloc: "SocketException ==>$functionName",
    );
    return "Connection Timeout, Please Try Again";
  } else {
    printLog("Unknown Exception ");
    blocLog(msg: e.toString(), bloc: functionName);
    return e.toString();
  }
}

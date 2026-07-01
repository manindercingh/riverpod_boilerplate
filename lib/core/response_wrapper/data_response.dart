part 'data_response.g.dart';

class ResponseWrapper<TModel> {
  bool? success;
  int? statusCode;
  String? message;
  String? token;
  TModel? data;
  bool? isRetryable;

  ResponseWrapper({
    this.success,
    this.statusCode,
    this.message,
    this.token,
    this.data,
    this.isRetryable,
  });

  factory ResponseWrapper.fromJson(
    Map<String, dynamic> json,
    TModel Function(Object? json) fromJsonT,
  ) => _$ResponseWrapperFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(TModel value) toJsonT) =>
      _$ResponseWrapperToJson(this, toJsonT);
}

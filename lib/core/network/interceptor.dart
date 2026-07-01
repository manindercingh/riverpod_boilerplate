import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:boilerplate_riverpod/app/routes/routes.dart';
import 'package:boilerplate_riverpod/core/base/all_getter.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

import 'http_service.dart';

class Injector {
  static final Injector _singleton = Injector._internal();
  static final _dio = Dio();
  factory Injector() {
    return _singleton;
  }

  Injector._internal();

  Dio getDio() {
    BaseOptions options = BaseOptions(
      receiveTimeout: const Duration(seconds: 90),
      connectTimeout: const Duration(seconds: 90),
    );
    _dio.options = options;
    _dio.options.followRedirects = false;
    _dio.options.headers["Content-Type"] = "application/json";
    _dio.interceptors.clear();
    /*    _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          compact: true,
          error: true,
          request: true,
        ));*/
    _dio.interceptors.add(LoggingInterceptors());
    return _dio;
  }

  static Options? getHeaderToken() {
    String? token = Getters.authToken;
    //int? userId = Getters.getLoginUser?.id;
    if (token != null) {
      //  printLog("Logged in user Id==>>$userId");
      printLog("AuthToken==>> Bearer $token");
      var headerOptions = Options(
        headers: {
          'Authorization': 'Bearer $token',
          // options.headers['Authorization'] = 'Bearer ' +usertoken!;
        },
      );
      return headerOptions;
    }
    return null;
  }
}

class LoggingInterceptors extends Interceptor {
  String printObject(Object object) {
    Map jsonMapped = json.decode(json.encode(object));
    JsonEncoder encoder = const JsonEncoder.withIndent('  ');
    String prettyPrint = encoder.convert(jsonMapped);
    return prettyPrint;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logConsole(
      "api url ===========> \n===========>${options.method.toUpperCase()} ${"${options.baseUrl}${options.path}"}",
    );
    logConsole(
      "<============================= HEADERS =============================> \n${options.headers}",
    );
    // logConsole("Headers:");
    // options.headers.forEach((k, v) => print('$k: $v'));
    logConsole("queryParameters:");
    options.queryParameters.forEach((k, v) => logConsole('$k: $v'));
    if (options.data != null) {
      try {
        FormData formData = options.data as FormData;

        var buffer = [];
        for (MapEntry<String, String> pair in formData.fields) {
          buffer.add('${pair.key}:${pair.value}');
        }
        logConsole("Body=======================>{${buffer.join(', ')}}");
      } catch (e) {
        logConsole(
          "Body=======================>: ${printObject(options.data)}",
        );
      }
    }
    logConsole(
      "--> END ${options.method.isNotEmpty ? options.method.toUpperCase() : 'METHOD'}",
    );
    return super.onRequest(options, handler);
  }

  // @override
  // void onError(DioException err, ErrorInterceptorHandler handler) {
  //   logConsole(
  //     "err.message================> ${err.message} ${(err.response?.requestOptions != null ? (err.response!.requestOptions.baseUrl + err.response!.requestOptions.path) : 'URL')}",
  //   );
  //   logConsole(
  //     "Error===========>${err.response != null ? err.response!.data : 'Unknown Error'}",
  //   );
  //   logConsole("<================ END HTTPS ================>");
  //   if (err.response?.statusCode == 401) {
  //     Getters.getLocalStorage.clearAll();
  //     offAllNamed(Getters.getContext!, Routes.login);
  //   }
  //   return super.onError(err, handler);
  // }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logConsole(
      "err.message================> ${err.message} "
      "${err.response?.requestOptions.baseUrl ?? ''}${err.response?.requestOptions.path ?? ''}",
    );

    logConsole(
      "Error===========>${err.response != null ? err.response!.data : 'Unknown Error'}",
    );

    logConsole("<================ END HTTPS ================>");

    final statusCode = err.response?.statusCode;
    final path = err.requestOptions.path;
    final hasToken = Getters.authToken != null && Getters.authToken!.isNotEmpty;

    final isLoginApi = path.contains(ApiConstants.epLogin);

    if (statusCode == 401 && hasToken && !isLoginApi) {
      Getters.getLocalStorage.clearAll();

      final context = Getters.getContext;
      if (context != null) {
        offAllNamed(context, Routes.login);
      }
    }

    return super.onError(err, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logConsole(
      "============= :STATUS_CODE: ============= ${response.statusCode} ${(response.requestOptions.baseUrl.isNotEmpty ? (response.requestOptions.baseUrl + response.requestOptions.path) : 'URL')}",
    );
    logConsole(
      "<============================= HEADERS =============================> \n${response.headers}",
    );
    // response.headers.forEach((k, v) => logConsole('$k: $v'));
    logConsole(
      "<============================= RESPONSE =============================> \n${response.data}",
    );
    logConsole(
      "<============================= END HTTP =============================>",
    );
    return super.onResponse(response, handler);
  }
}

import 'package:boilerplate_riverpod/core/base/all_getter.dart';
import 'package:boilerplate_riverpod/core/network/http_service.dart';
import 'package:boilerplate_riverpod/core/response_wrapper/data_response.dart';

import '../models/user_model.dart';

abstract class AuthDataSource {
  Future<ResponseWrapper<UserModel?>?> logInUser({
    required Map<String, dynamic> body,
  });

  Future<ResponseWrapper<UserModel?>?> logoutUser({
    required Map<String, dynamic> body,
  });
}

class AuthDataSourceImpl extends AuthDataSource {
  @override
  Future<ResponseWrapper<UserModel?>?> logInUser({
    required Map<String, dynamic> body,
  }) async {
    final baseUrl = ApiConstants.base.trim();

    if (baseUrl.isEmpty) {
      return ResponseWrapper<UserModel?>(
        success: true,
        message: 'Mock login successful',
        data: UserModel(
          id: 'boilerplate-user',
          email: body['email']?.toString(),
          token: 'mock-token',
        ),
      );
    }

    return Getters.getHttpService.request<UserModel>(
      body: body,
      url: ApiConstants.epLogin,
      fromJson: UserModel.fromJson,
    );
  }

  @override
  Future<ResponseWrapper<UserModel?>?> logoutUser({
    required Map<String, dynamic> body,
  }) async {
    final baseUrl = ApiConstants.base.trim();

    if (baseUrl.isEmpty) {
      return ResponseWrapper<UserModel?>(
        success: true,
        message: 'Mock logout successful',
      );
    }

    return Getters.getHttpService.request<UserModel>(
      body: body,
      url: ApiConstants.epLogout,
      fromJson: UserModel.fromJson,
    );
  }
}

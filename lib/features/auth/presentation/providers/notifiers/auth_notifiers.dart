import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:boilerplate_riverpod/core/base/all_getter.dart';
import 'package:boilerplate_riverpod/core/network/global_api_error_retry_manager.dart';
import 'package:boilerplate_riverpod/features/auth/data/models/user_model.dart';
import 'package:boilerplate_riverpod/shared/helpers/validator.dart';
import 'package:boilerplate_riverpod/shared/widgets/toast_service.dart';

import '../../../domain/usecases/auth_usecase.dart';
import '../../states/auth_states.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier({required this.authUseCase}) : super(AuthInitial());

  final AuthUseCase authUseCase;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void clearLoginController() {
    emailController.clear();
    passwordController.clear();
  }

  Future<void> onLoginButtonClick({
    required String emailRequiredMessage,
    required String invalidEmailMessage,
    required String passwordRequiredMessage,
    required String invalidPasswordMessage,
    required String noInternetMessage,
  }) async {
    final errorMessage = _validateLoginFields(
      emailRequiredMessage: emailRequiredMessage,
      invalidEmailMessage: invalidEmailMessage,
      passwordRequiredMessage: passwordRequiredMessage,
      invalidPasswordMessage: invalidPasswordMessage,
    );

    if (errorMessage != null) {
      ToastService.show(msg: errorMessage);
      return;
    }

    await callLoginApi(noInternetMessage: noInternetMessage);
  }

  Future<void> callLoginApi({required String noInternetMessage}) async {
    state = const AuthLoading(action: AuthAction.login);

    try {
      if (!(await Getters.networkInfo.isConnected)) {
        state = AuthFailed(action: AuthAction.login, error: noInternetMessage);
        return;
      }

      final body = {
        'email': emailController.text.trim(),
        'password': passwordController.text.trim(),
      };

      final result = await authUseCase.callLogin(body: body);
      await result.fold(
        (error) async {
          GlobalApiErrorRetryManager.instance.addFailureRetry(
            failure: error,
            key: 'login:${emailController.text.trim()}',
            retry: () => callLoginApi(noInternetMessage: noInternetMessage),
          );
          state = AuthFailed(action: AuthAction.login, error: error.message);
        },
        (user) async {
          await _persistLogin(user);
          state = AuthSuccess(action: AuthAction.login);
        },
      );
    } catch (error) {
      state = AuthFailed(action: AuthAction.login, error: error.toString());
    }
  }

  Future<void> _persistLogin(UserModel? user) async {
    final token = user?.token?.trim();
    if (token != null && token.isNotEmpty) {
      await Getters.getLocalStorage.saveToken(token);
    }

    await Getters.getLocalStorage.saveIsLogin(userId: user?.id);
  }

  String? _validateLoginFields({
    required String emailRequiredMessage,
    required String invalidEmailMessage,
    required String passwordRequiredMessage,
    required String invalidPasswordMessage,
  }) {
    return Validator.validateLogin(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      emailRequiredMessage: emailRequiredMessage,
      invalidEmailMessage: invalidEmailMessage,
      passwordRequiredMessage: passwordRequiredMessage,
      invalidPasswordMessage: invalidPasswordMessage,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

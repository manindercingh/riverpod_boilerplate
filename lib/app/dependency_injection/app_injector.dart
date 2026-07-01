import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:boilerplate_riverpod/app/config/http_overrides.dart';
import 'package:boilerplate_riverpod/core/network/http_service.dart';
import 'package:boilerplate_riverpod/core/network/interceptor.dart';
import 'package:boilerplate_riverpod/core/network/network_info.dart';
import 'package:boilerplate_riverpod/core/services/env_helper.dart';
import 'package:boilerplate_riverpod/core/storage/local_storage.dart';
import 'package:boilerplate_riverpod/features/auth/data/datasource/auth_data_source.dart';
import 'package:boilerplate_riverpod/features/auth/data/repositories/auth_repo_implementation.dart';
import 'package:boilerplate_riverpod/features/auth/domain/usecases/auth_usecase.dart';

class AppInjector {
  static Future<void> initBeforeRunApp() async {
    HttpOverrides.global = MyHttpOverrides();
    await EnvHelper.instance.init();
    await SecureStorageHelper.instance.init();

    _registerDependencies();

    await GetIt.I.allReady();
  }

  static void _registerDependencies() {
    if (!GetIt.I.isRegistered<SecureStorageHelper>()) {
      GetIt.I.registerSingleton<SecureStorageHelper>(
        SecureStorageHelper.instance,
      );
    }
    if (!GetIt.I.isRegistered<Injector>()) {
      GetIt.I.registerLazySingleton<Injector>(Injector.new);
    }
    if (!GetIt.I.isRegistered<Connectivity>()) {
      GetIt.I.registerLazySingleton<Connectivity>(Connectivity.new);
    }
    if (!GetIt.I.isRegistered<NetworkInfo>()) {
      GetIt.I.registerLazySingleton<NetworkInfo>(
        () => NetworkInfoImplementation(GetIt.I<Connectivity>()),
      );
    }
    if (!GetIt.I.isRegistered<ApiProvider>()) {
      GetIt.I.registerLazySingleton<ApiProvider>(ApiProvider.new);
    }
    if (!GetIt.I.isRegistered<AuthDataSource>()) {
      GetIt.I.registerLazySingleton<AuthDataSource>(AuthDataSourceImpl.new);
    }
    if (!GetIt.I.isRegistered<AuthRepository>()) {
      GetIt.I.registerLazySingleton<AuthRepository>(
        () => AuthRepoImpl(dataSource: GetIt.I<AuthDataSource>()),
      );
    }
    if (!GetIt.I.isRegistered<AuthUseCase>()) {
      GetIt.I.registerLazySingleton<AuthUseCase>(
        () => AuthUseCaseImpl(repository: GetIt.I<AuthRepository>()),
      );
    }
  }
}

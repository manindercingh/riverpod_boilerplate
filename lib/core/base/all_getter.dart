import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:boilerplate_riverpod/shared/loaders/loader.dart';
import '../network/http_service.dart';
import '../network/network_info.dart';
import '../storage/local_storage.dart';

/// general getter

class Getters {
  Getters._();

  static GlobalKey<NavigatorState> get navKey => LoaderManager.navigatorKey;

  static DateTime get now => DateTime.now();

  static SecureStorageHelper get getLocalStorage {
    if (GetIt.I.isRegistered<SecureStorageHelper>()) {
      return GetIt.I.get<SecureStorageHelper>();
    }
    return SecureStorageHelper.instance;
  }

  static ApiProvider get getHttpService => GetIt.I.get<ApiProvider>();

  static NetworkInfo get networkInfo => GetIt.I.get<NetworkInfo>();

  // static SettingsRepo get settingsRepo => GetIt.I.get<SettingsRepo>();
  // static PaymentRepo get paymentRepo => GetIt.I.get<PaymentRepo>();
  static BuildContext? get getContext => navKey.currentContext;

  // static UserModel? get getLoginUser => GetIt.I.get<LocalStorage>().getLoginUser();

  static String? get authToken => getLocalStorage.token;

  //static bool get hasProfileDate => GetIt.I.get<LocalStorage>().getLoginUser()?.firstName != null;
}

part of '../../core/network/http_service.dart';

abstract final class ApiConstants {
  static EnvHelper get _env => EnvHelper.instance;

  static String get base => _env.baseUrl;

  static String get baseUrl => "$base/api/v1";

  static String get epLogin => "$baseUrl/auth/login";

  static String get epLogout => "$baseUrl/auth/logout";
}

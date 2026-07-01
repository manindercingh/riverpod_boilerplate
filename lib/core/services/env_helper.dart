import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvHelper {
  EnvHelper._();

  static final EnvHelper instance = EnvHelper._();

  /// Initialize env (call this before runApp if needed)
  Future<void> init({String fileName = ".env"}) async {
    await dotenv.load(fileName: fileName);
  }

  /// Generic getter
  String get(String key, {String defaultValue = ""}) {
    return dotenv.env[key] ?? defaultValue;
  }

  String get baseUrl => get("BASE_URL");

  String get socketBaseUrl => get("SOCKET_BASE_URL");
}

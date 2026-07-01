import 'package:shared_preferences/shared_preferences.dart';

class SecureStorageHelper {
  SecureStorageHelper._();

  static final SecureStorageHelper instance = SecureStorageHelper._();

  SharedPreferences? _prefs;

  static const String _token = "token";
  static const String _isLogin = "isLogin";
  static const String _userIdKey = 'user_id';
  static const String _userID = "userID";
  static const String _languageCode = "languageCode";

  // -------------------------------
  // In-memory cache
  // -------------------------------
  String? _cachedToken;
  bool? _cachedIsLogin;
  String? _cachedUserId;
  String? _cachedLanguageCode;

  /// 🔥 FAST – synchronous
  String? get token => _cachedToken;

  String? get userId => _cachedUserId;

  String? get userID => _cachedUserId;

  String get languageCode =>
      _validatedLanguageCode(_cachedLanguageCode) ?? 'en';

  bool get isInitialized => _prefs != null;

  // -------------------------------
  // FLAGS
  // -------------------------------
  bool get isLogin => _cachedIsLogin ?? false;

  // -------------------------------
  // INIT (call once on app start)
  // -------------------------------
  Future<void> init() async {
    if (_prefs != null) return;

    _prefs ??= await SharedPreferences.getInstance();

    _cachedToken = _prefs?.getString(_token);
    _cachedIsLogin = _prefs?.getBool(_isLogin);
    _cachedUserId = _prefs?.getString(_userIdKey) ?? _prefs?.getString(_userID);
    _cachedLanguageCode = _prefs?.getString(_languageCode);
  }

  String? _validatedLanguageCode(String? languageCode) {
    switch (languageCode) {
      case 'en':
      case 'ar':
        return languageCode;
      default:
        return null;
    }
  }

  /// Secure write
  Future<void> saveToken(String? token) async {
    _cachedToken = token;

    if (token == null) {
      await _prefs!.remove(_token);
    } else {
      await _prefs!.setString(_token, token);
    }
  }

  Future<void> saveUserId(String userId) async {
    final normalizedUserId = userId.trim();
    if (normalizedUserId.isEmpty) return;

    if (!isInitialized) {
      await init();
    }

    _cachedUserId = normalizedUserId;
    await _prefs!.setString(_userIdKey, normalizedUserId);
    await _prefs!.setString(_userID, normalizedUserId);
  }

  Future<String?> getUserId() async {
    if (!isInitialized) {
      await init();
    }

    return _prefs?.getString(_userIdKey) ?? _prefs?.getString(_userID);
  }

  Future<void> saveUserID(String? id) async {
    final normalizedUserId = id?.trim();
    _cachedUserId = normalizedUserId?.isEmpty == true ? null : normalizedUserId;

    if (_cachedUserId == null) {
      await _prefs!.remove(_userIdKey);
      await _prefs!.remove(_userID);
    } else {
      await _prefs!.setString(_userIdKey, _cachedUserId!);
      await _prefs!.setString(_userID, _cachedUserId!);
    }
  }

  Future<void> saveIsLogin({String? userId}) async {
    final normalizedUserId = userId?.trim();
    _cachedUserId = normalizedUserId?.isEmpty == true ? null : normalizedUserId;
    _cachedIsLogin = true;

    await _prefs!.setBool(_isLogin, true);

    if (_cachedUserId != null) {
      await _prefs!.setString(_userIdKey, _cachedUserId!);
      await _prefs!.setString(_userID, _cachedUserId!);
    }
  }

  Future<void> saveLanguageCode(String value) async {
    final supportedLanguageCode = _validatedLanguageCode(value);
    if (supportedLanguageCode == null) return;

    if (!isInitialized) {
      await init();
    }

    _cachedLanguageCode = supportedLanguageCode;
    await _prefs!.setString(_languageCode, supportedLanguageCode);
  }

  // -------------------------------
  // CLEAR
  // -------------------------------
  Future<void> clearAll() async {
    _cachedToken = null;

    _cachedIsLogin = false;
    _cachedUserId = null;
    _cachedLanguageCode = null;

    await _prefs?.remove(_token);
    await _prefs?.remove(_isLogin);
    await _prefs?.remove(_userIdKey);
    await _prefs?.remove(_userID);
    await _prefs?.remove(_languageCode);
  }
}

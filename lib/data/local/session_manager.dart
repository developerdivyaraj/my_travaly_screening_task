import 'package:my_travaly_screening_task/my_travaly.dart';

/// Storage manager to store and retrieve data from local storage
class StorageManager {
  static final StorageManager instance = StorageManager._internal();

  factory StorageManager() {
    return instance;
  }

  StorageManager._internal();

  static const String _authToken = 'auth_token';
  static const String _themeData = 'themeData';
  static const String _userData = 'userData';
  static const String _userPassword = 'userPassword';
  static const String _userLanguage = 'userLanguage';
  static const String _visitorToken = 'visitorToken';

  // Private storage instance - implementation detail hidden from outside
  final GetStorage _localStorage = GetStorage();

  /// Set auth token after login-signup
  void setAuthToken(String token) {
    _localStorage.write(_authToken, token);
  }

  String? getAuthToken() {
    return _localStorage.read(_authToken);
  }

  /// Save Visitor token from deviceRegister
  Future<void> saveVisitorToken(String token) async {
    await _localStorage.write(_visitorToken, token);
  }

  String? getVisitorToken() {
    return _localStorage.read(_visitorToken);
  }

  /// Save User details
  Future<void> saveUserDetails(UserResponse? user) async {
    await _localStorage.write(_userData, user?.toJson());
  }

  UserResponse? getUserDetails() {
    final data = _localStorage.read(_userData);
    if (data == null) return null;
    if (data is Map<String, dynamic>) {
      return UserResponse.fromJson(data);
    } else {
      printWrapped('Unexpected data type: ${data.runtimeType}');
      return null;
    }
  }

  /// Remove user details
  void removeUserDetails() {
    _localStorage.remove(_userData);
  }

  /// Set theme data
  void setTheme(String theme) {
    _localStorage.write(_themeData, theme);
  }

  String getTheme() {
    return _localStorage.read(_themeData) ?? 'light';
  }

  bool getSystemTheme() {
    //TODO: need to implement
    return true;
  }

  /// Clear all data stored in local
  Future<void> clearSession() async {
    await _localStorage.erase();
  }

  ///Methods for changing password
  Future<void> saveUserPassword(String password) async {
    await _localStorage.write(_userPassword, password);
  }

  String? getUserPassword() {
    return _localStorage.read(_userPassword);
  }

  void removeUserPassword() {
    _localStorage.remove(_userPassword);
  }

  /// Get user languages stored in local
  String? getUserLanguage() {
    return _localStorage.read(_userLanguage);
  }

  /// Save user language
  void saveUserLanguage(String languageCode) {
    _localStorage.write(_userLanguage, languageCode);
  }
}

import 'package:get_storage/get_storage.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final GetStorage _storage = GetStorage();
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _userPhoneKey = 'user_phone';

  bool get isLoggedIn => _storage.read(_isLoggedInKey) ?? false;
  
  String get userName => _storage.read(_userNameKey) ?? '';
  
  String get userEmail => _storage.read(_userEmailKey) ?? '';
  
  String get userPhone => _storage.read(_userPhoneKey) ?? '';

  Future<void> login({
    required String name,
    required String email,
    required String phone,
  }) async {
    await _storage.write(_isLoggedInKey, true);
    await _storage.write(_userNameKey, name);
    await _storage.write(_userEmailKey, email);
    await _storage.write(_userPhoneKey, phone);
  }

  Future<void> logout() async {
    await _storage.remove(_isLoggedInKey);
    await _storage.remove(_userNameKey);
    await _storage.remove(_userEmailKey);
    await _storage.remove(_userPhoneKey);
  }

  bool isFirstTimeUser() {
    return !isLoggedIn;
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_service.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  static const _storage = FlutterSecureStorage();
  UserModel? _user;
  bool _isLoggedIn = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> login(String email, String password) async {
    final data = await ApiService.post('/auth/login', {
      'email': email,
      'password': password,
    }, auth: false);
    await _storage.write(key: 'auth_token', value: data['token']);
    _user = UserModel.fromJson(data['user']);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> register(String name, String email, String phone, String password) async {
    final data = await ApiService.post('/auth/register', {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    }, auth: false);
    await _storage.write(key: 'auth_token', value: data['token']);
    _user = UserModel.fromJson(data['user']);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}

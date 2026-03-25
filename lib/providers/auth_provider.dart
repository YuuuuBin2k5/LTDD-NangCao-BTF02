import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../core/secure_storage.dart';
import '../models/auth_response.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final SecureStorage _storage = SecureStorage();

  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  bool get isAuthenticated => _user != null;

  Future<void> login(String email, String password) async {
    _setLoading(true);
    final response = await _authService.login(email, password);
    if (response.success && response.token != null) {
      await _storage.saveToken(response.token!);
      if (response.refreshToken != null) {
        await _storage.saveRefreshToken(response.refreshToken!);
      }
      _user = response.user;
      _error = null;
    } else {
      _error = response.message;
    }
    _setLoading(false);
  }

  Future<bool> register(String email, String password) async {
    _setLoading(true);
    final response = await _authService.register(email, password);
    _setLoading(false);
    if (response.success) {
      _error = null;
      return true;
    } else {
      _error = response.message;
      return false;
    }
  }

  Future<bool> verifyOtp(String email, String otp) async {
    _setLoading(true);
    final response = await _authService.verifyOtp(email, otp);
    _setLoading(false);
    if (response.success) {
      _error = null;
      return true;
    } else {
      _error = response.message;
      return false;
    }
  }

  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    final response = await _authService.forgotPassword(email);
    _setLoading(false);
    if (response.success) {
      _error = null;
      return true;
    } else {
      _error = response.message;
      return false;
    }
  }

  Future<bool> resetPassword(String email, String otp, String newPassword) async {
    _setLoading(true);
    final response = await _authService.resetPassword(email, otp, newPassword);
    _setLoading(false);
    if (response.success) {
      _error = null;
      return true;
    } else {
      _error = response.message;
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.clearAll();
    _user = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
}

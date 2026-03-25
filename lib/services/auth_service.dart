import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../models/auth_response.dart';

class AuthService {
  final Dio _dio = ApiClient().dio;

  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'Login failed');
    }
  }

  Future<AuthResponse> register(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {'email': email, 'password': password},
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'Registration failed');
    }
  }

  Future<AuthResponse> verifyOtp(String email, String otp) async {
    try {
      final response = await _dio.post(
        ApiConstants.verifyOtp,
        data: {'email': email, 'otp': otp},
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'OTP verification failed');
    }
  }

  Future<AuthResponse> forgotPassword(String email) async {
    try {
      final response = await _dio.post(
        ApiConstants.forgotPassword,
        data: {'email': email},
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'Forgot password request failed');
    }
  }

  Future<AuthResponse> resetPassword(String email, String otp, String newPassword) async {
    try {
      final response = await _dio.post(
        ApiConstants.resetPassword,
        data: {
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
        },
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'Password reset failed');
    }
  }

  Future<AuthResponse> resendOtp(String email) async {
    try {
      final response = await _dio.post(
        ApiConstants.resendOtp,
        data: {'email': email},
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      return AuthResponse.error(e.response?.data['message'] ?? 'Resend OTP failed');
    }
  }
}

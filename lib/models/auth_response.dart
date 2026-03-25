import 'user_model.dart';

class AuthResponse {
  final String? token;
  final String? refreshToken;
  final User? user;
  final String? message;
  final bool success;

  AuthResponse({
    this.token,
    this.refreshToken,
    this.user,
    this.message,
    required this.success,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json, {bool success = true}) {
    return AuthResponse(
      token: json['token'],
      refreshToken: json['refreshToken'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      message: json['message'],
      success: success,
    );
  }

  factory AuthResponse.error(String message) {
    return AuthResponse(
      message: message,
      success: false,
    );
  }
}

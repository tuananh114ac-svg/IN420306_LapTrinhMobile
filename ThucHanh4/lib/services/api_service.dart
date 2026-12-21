import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiResult {
  final bool success;
  final String message;
  final String? token;

  const ApiResult({
    required this.success,
    required this.message,
    this.token,
  });
}

class ApiService {
  static const Duration _timeout = Duration(seconds: 12);

  static Future<String?> getRandomFact() async {
    final uri = Uri.parse('https://catfact.ninja/fact');
    try {
      final response = await http.get(uri).timeout(_timeout);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return data['fact']?.toString();
      }
      throw Exception('Lỗi máy chủ (HTTP ${response.statusCode})');
    } on SocketException {
      throw Exception('Không có kết nối mạng');
    } on TimeoutException {
      throw Exception('Hết thời gian chờ phản hồi');
    } on FormatException {
      throw Exception('Dữ liệu JSON không hợp lệ');
    }
  }

  static Future<ApiResult> registerAPI({
    required String email,
    required String password,
  }) async {
    return _postAuth(
      url: 'https://reqres.in/api/register',
      email: email,
      password: password,
      successFallback: 'Đăng ký thành công',
    );
  }

  static Future<ApiResult> loginAPI({
    required String email,
    required String password,
  }) async {
    return _postAuth(
      url: 'https://reqres.in/api/login',
      email: email,
      password: password,
      successFallback: 'Đăng nhập thành công',
    );
  }

  static Future<ApiResult> _postAuth({
    required String url,
    required String email,
    required String password,
    required String successFallback,
  }) async {
    try {
      final response = await http
          .post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim(),
          'password': password,
        }),
      )
          .timeout(_timeout);

      Map<String, dynamic> body = {};
      if (response.body.isNotEmpty) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          body = decoded;
        }
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult(
          success: true,
          message: successFallback,
          token: body['token']?.toString(),
        );
      }

      return ApiResult(
        success: false,
        message: body['error']?.toString() ??
            'Thất bại (HTTP ${response.statusCode})',
      );
    } on SocketException {
      return const ApiResult(
        success: false,
        message: 'Không có kết nối mạng',
      );
    } on TimeoutException {
      return const ApiResult(
        success: false,
        message: 'Hết thời gian chờ phản hồi',
      );
    } catch (e) {
      return ApiResult(success: false, message: 'Lỗi kết nối: $e');
    }
  }
}
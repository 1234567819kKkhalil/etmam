import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/storage/token_storage.dart';
import 'package:flutter/foundation.dart';

abstract final class DioClient {
  static Dio create(TokenStorage tokenStorage, {required Future<void> Function() onUnauthorized}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json', 'Accept-Language': 'ar'},
      ),
    );

    dio.interceptors.add(AuthInterceptor(tokenStorage, onUnauthorized));
    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    }
    return dio;
  }
}

/// بيحط التوكن بكل طلب. إذا السيرفر رجّع 401 بيعمل تسجيل خروج،
/// والراوتر بيرجّع المستخدم لشاشة الدخول لحاله.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage, this._onUnauthorized);

  final TokenStorage _tokenStorage;
  final Future<void> Function() _onUnauthorized;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokenStorage.read();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _onUnauthorized();
    }
    handler.next(err);
  }
}

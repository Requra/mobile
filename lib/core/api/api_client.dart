import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:requra/core/network/api_constants.dart';
import 'package:requra/core/storage/secure_token_storage.dart';
import 'package:requra/core/navigation/navigator_key.dart';
import 'package:requra/core/global_widgets/app_snackbar.dart';

class ApiClient {
  late Dio _dio;
  bool _isRefreshing = false;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final tokenStorage = const SecureTokenStorage();
          final token = await tokenStorage.readAccessToken();
          final guestToken = await tokenStorage.readGuestAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          } else if (guestToken != null && guestToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $guestToken';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          // Attempt token refresh on 401 before giving up
          if (e.response?.statusCode == 401 && !_isRefreshing) {
            final retried = await _tryRefreshAndRetry(e, handler);
            if (retried) return;
          }

          String message;

          switch (e.type) {
            case DioExceptionType.connectionTimeout:
              message = 'Connection timeout';
              break;

            case DioExceptionType.sendTimeout:
              message = 'Send timeout';
              break;

            case DioExceptionType.receiveTimeout:
              message = 'Receive timeout';
              break;

            case DioExceptionType.connectionError:
              message = 'No internet connection';
              break;

            case DioExceptionType.badResponse:
              final statusCode = e.response?.statusCode;
              if (statusCode == 401) {
                message = 'Session expired. Please log in again.';
                _handleUnauthorized();
                break;
              }

              final data = e.response?.data;
              if (data is Map<String, dynamic>) {
                if (data['errors'] != null &&
                    ((data['errors'] is List &&
                            (data['errors'] as List).isNotEmpty) ||
                        (data['errors'] is Map &&
                            (data['errors'] as Map).isNotEmpty))) {
                  message = data['errors'].toString();
                } else if (data['message'] != null &&
                    data['message'].toString().isNotEmpty) {
                  message = data['message'].toString();
                } else if (data['title'] != null &&
                    data['title'].toString().isNotEmpty) {
                  message = data['title'].toString();
                } else {
                  message = 'Server error (${statusCode})';
                }
              } else {
                message = 'Server error (${statusCode ?? 'Unknown'})';
              }
              break;

            case DioExceptionType.cancel:
              message = 'Request cancelled';
              break;

            default:
              message = 'Unexpected error';
          }

          handler.next(
            DioException(
              requestOptions: e.requestOptions,
              response: e.response,
              type: e.type,
              error: message,
              message: message,
            ),
          );
        },
      ),
    );
  }

  /// Attempts to refresh the access token and retry the failed request.
  /// Returns true if the retry was handled (success or fail), false if
  /// refresh was not possible and normal error handling should continue.
  Future<bool> _tryRefreshAndRetry(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    _isRefreshing = true;
    try {
      final tokenStorage = const SecureTokenStorage();
      final refreshToken = await tokenStorage.readRefreshToken();

      if (refreshToken == null || refreshToken.trim().isEmpty) {
        return false;
      }

      // Call the refresh endpoint directly (bypasses interceptors)
      final refreshDio = Dio(BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ));

      final response = await refreshDio.post(
        ApiConstants.refreshToken,
        data: {'refreshToken': refreshToken.trim()},
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final isSuccess = data['isSuccess'] == true || data['success'] == true;
        final responseData = data['data'];

        if (isSuccess && responseData is Map<String, dynamic>) {
          final newAccessToken =
              (responseData['token'] ?? '').toString().trim();
          final newRefreshToken =
              (responseData['refreshToken'] ?? '').toString().trim();

          if (newAccessToken.isNotEmpty) {
            await tokenStorage.saveTokens(
              accessToken: newAccessToken,
              refreshToken: newRefreshToken,
            );

            // Retry the original request with the new token
            final opts = error.requestOptions;
            opts.headers['Authorization'] = 'Bearer $newAccessToken';

            final retryResponse = await _dio.fetch(opts);
            handler.resolve(retryResponse);
            return true;
          }
        }
      }

      return false;
    } on DioException {
      return false;
    } catch (_) {
      return false;
    } finally {
      _isRefreshing = false;
    }
  }

  void _handleUnauthorized() async {
    final tokenStorage = const SecureTokenStorage();
    await tokenStorage.clearTokens();

    if (navigatorKey.currentContext != null) {
      AppSnackbar.showError(
        navigatorKey.currentContext!,
        'Session expired. Please log in again.',
      );
      Navigator.of(
        navigatorKey.currentContext!,
        rootNavigator: true,
      ).pushNamedAndRemoveUntil('/login', (route) => false);
    }
  }

  Dio get dio => _dio;
}


import 'package:dio/dio.dart';
import '../error/failures.dart';

class ApiClient {
  final String baseUrl;
  final Dio dio;

  ApiClient({
    required this.baseUrl,
    Dio? dio,
  }) : dio = dio ?? Dio(
          BaseOptions(
            baseUrl: baseUrl,
            headers: {
              'Content-Type': 'application/json',
            },
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
          ),
        );

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    try {
      final options = Options(
        headers: token != null
            ? {'Authorization': 'Bearer $token'}
            : null,
      );

      final response = await dio.post(
        endpoint,
        data: body,
        options: options,
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw NetworkFailure('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    String? token,
  }) async {
    try {
      final options = Options(
        headers: token != null
            ? {'Authorization': 'Bearer $token'}
            : null,
      );

      final response = await dio.get(
        endpoint,
        options: options,
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw NetworkFailure('Network error: ${e.toString()}');
    }
  }

  Map<String, dynamic> _handleResponse(Response response) {
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      if (response.data == null) {
        return {};
      }
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
      return {};
    }
    return {};
  }

  Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        if (statusCode == 400) {
          final message = _extractErrorMessage(data);
          return ValidationFailure(message ?? 'Validation error');
        } else if (statusCode == 401) {
          return const ValidationFailure('Unauthorized - invalid credentials');
        } else if (statusCode == 409) {
          final message = _extractErrorMessage(data);
          return ValidationFailure(message ?? 'Conflict error');
        } else {
          final message = _extractErrorMessage(data);
          return ServerFailure(message ?? 'Server error');
        }
      case DioExceptionType.cancel:
        return const NetworkFailure('Request cancelled');
      case DioExceptionType.unknown:
        if (error.error.toString().contains('SocketException')) {
          return const NetworkFailure('No internet connection');
        }
        return NetworkFailure('Network error: ${error.message}');
      default:
        return NetworkFailure('Network error: ${error.message}');
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message']?.toString();
    } else if (data is String) {
      try {
        final json = data;
        // Try to parse if it's a JSON string
        return json;
      } catch (e) {
        return data;
      }
    }
    return null;
  }
}

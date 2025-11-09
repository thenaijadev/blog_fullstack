import '../../core/constants/api_constants.dart';
import '../../core/error/failures.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });

  Future<void> signOut(String token);

  Future<UserModel?> getCurrentUser(String token);

  Future<void> verifyEmail(String code, String email);

  Future<void> resendVerificationEmail(String email);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.post(
        ApiConstants.signInEndpoint,
        {
          'email': email,
          'password': password,
        },
      );

      final userData = response['user'] as Map<String, dynamic>;
      final token = response['accessToken'] as String;

      final user = UserModel.fromJson(userData);
      return user.copyWith(token: token);
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final body = {
        'email': email,
        'password': password,
      };
      
      if (name != null && name.isNotEmpty) {
        body['name'] = name;
      }

      final response = await apiClient.post(
        ApiConstants.signUpEndpoint,
        body,
      );

      final userData = response['user'] as Map<String, dynamic>;
      final token = response['accessToken'] as String;

      final user = UserModel.fromJson(userData);
      return user.copyWith(token: token);
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> signOut(String token) async {
    try {
      await apiClient.post(
        ApiConstants.signOutEndpoint,
        {},
        token: token,
      );
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser(String token) async {
    try {
      final response = await apiClient.get(
        ApiConstants.getCurrentUserEndpoint,
        token: token,
      );

      if (response.isEmpty) {
        return null;
      }

      return UserModel.fromJson(response);
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> verifyEmail(String code, String email) async {
    try {
      await apiClient.post(
        ApiConstants.verifyEmailCodeEndpoint,
        {
          'email': email,
          'code': code,
        },
      );
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> resendVerificationEmail(String email) async {
    try {
      await apiClient.post(
        ApiConstants.resendVerificationEndpoint,
        {
          'email': email,
        },
      );
    } catch (e) {
      if (e is Failure) {
        rethrow;
      }
      throw ServerFailure(e.toString());
    }
  }
}

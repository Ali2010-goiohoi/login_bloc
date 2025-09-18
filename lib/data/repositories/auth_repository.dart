import '../../core/client.dart';
import '../../login_response.dart';

class AuthRepository {
  final ApiClient client;

  AuthRepository(this.client);

  Future<LoginResponse> login({
    required String login,
    required String password,
  }) async {
    try {
      final response = await client.dio.post(
        "/auth/login",
        data: {
          "login": login,
          "password": password,
        },
      );

      return LoginResponse.fromJson(response.data);
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }
}

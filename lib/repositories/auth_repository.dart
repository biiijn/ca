import '../models/user_model.dart';
import '../core/services/mock_data_service.dart';
import '../core/services/auth_service.dart';

// Authentication Repository
class AuthRepository {
  final AuthService _authService = AuthService();

  Future<User?> login(String email, String password) async {
    try {
      final user = await MockDataService.validateLogin(email, password);
      if (user != null) {
        await _authService.saveSession(
          userId: user.id,
          email: user.email,
          name: user.name,
          token: user.token,
        );
      }
      return user;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    await _authService.clearSession();
  }

  Future<User?> getCurrentUser() async {
    if (!_authService.isLoggedIn()) return null;
    final userId = _authService.getUserId();
    final email = _authService.getUserEmail();
    final name = _authService.getUserName();
    final token = _authService.getAuthToken();
    if (userId == null || email == null || name == null) return null;
    return User(id: userId, email: email, name: name, phone: '', token: token);
  }

  bool isAuthenticated() {
    return _authService.isLoggedIn();
  }
}

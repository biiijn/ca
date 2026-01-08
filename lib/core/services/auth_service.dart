import 'storage_service.dart';

// Service for managing authentication state
class AuthService {
  final StorageService _storageService = StorageService();

  // Save user session
  Future<void> saveSession({
    required String userId,
    required String email,
    required String name,
    String? token,
  }) async {
    await _storageService.saveString(StorageService.keyUserId, userId);
    await _storageService.saveString(StorageService.keyUserEmail, email);
    await _storageService.saveString(StorageService.keyUserName, name);
    if (token != null) {
      await _storageService.saveString(StorageService.keyAuthToken, token);
    }
    await _storageService.saveBool(StorageService.keyIsLoggedIn, true);
  }

  // Clear user session
  Future<void> clearSession() async {
    await _storageService.remove(StorageService.keyUserId);
    await _storageService.remove(StorageService.keyUserEmail);
    await _storageService.remove(StorageService.keyUserName);
    await _storageService.remove(StorageService.keyAuthToken);
    await _storageService.saveBool(StorageService.keyIsLoggedIn, false);
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _storageService.getBool(StorageService.keyIsLoggedIn) ?? false;
  }

  // Get user ID
  String? getUserId() {
    return _storageService.getString(StorageService.keyUserId);
  }

  // Get user email
  String? getUserEmail() {
    return _storageService.getString(StorageService.keyUserEmail);
  }

  // Get user name
  String? getUserName() {
    return _storageService.getString(StorageService.keyUserName);
  }

  // Get auth token
  String? getAuthToken() {
    return _storageService.getString(StorageService.keyAuthToken);
  }
}

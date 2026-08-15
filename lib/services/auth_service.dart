import '../models/user_model.dart';
import 'local_storage_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final LocalStorageService _storage = LocalStorageService();

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<void> initialize() async {
    _currentUser = await _storage.getCurrentUser();
  }

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    String rollNo = '',
    required String department,
    String batch = '',
    required String role,
    String imagePath = '',
  }) async {
    final existingUser = await _storage.getUserByEmail(email);
    if (existingUser != null) {
      throw Exception('An account with this email already exists.');
    }

    final uid = DateTime.now().millisecondsSinceEpoch.toString();
    final newUser = UserModel(
      uid: uid,
      name: name.trim(),
      email: email.trim().toLowerCase(),
      password: password,
      rollNo: rollNo.trim(),
      department: department,
      batch: batch,
      role: role.trim().toLowerCase(),
      imagePath: imagePath,
      createdAt: DateTime.now(),
    );

    await _storage.saveUser(newUser);
    await _storage.saveCurrentUser(newUser);
    _currentUser = newUser;
    return newUser;
  }

  Future<UserModel> login(String email, String password) async {
    final user = await _storage.getUserByEmail(email);
    if (user == null) {
      throw Exception('User not found. Please sign up.');
    }

    if (user.password != password) {
      throw Exception('Invalid password. Please try again.');
    }

    await _storage.saveCurrentUser(user);
    _currentUser = user;
    return user;
  }

  Future<void> logout() async {
    _currentUser = null;
    await _storage.clearCurrentUser();
  }

  Future<void> resetPassword(String email) async {
    final user = await _storage.getUserByEmail(email);
    if (user == null) {
      throw Exception('No account found associated with this email.');
    }
    // Simple password reset fallback simulation
    final updatedUser = user.copyWith(password: '123456');
    await _storage.updateUser(updatedUser);
  }

  Future<void> updateCurrentProfile(UserModel updatedUser) async {
    await _storage.updateUser(updatedUser);
    await _storage.saveCurrentUser(updatedUser);
    _currentUser = updatedUser;
  }
}
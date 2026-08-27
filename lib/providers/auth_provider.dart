import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/mock_api_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserRole get currentRole => _currentUser?.role ?? UserRole.employee;

  Future<bool> login({
    required String usernameOrEmail,
    required String password,
    required UserRole role,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final authenticatedUser = await MockApiService.authenticate(
      identifier: usernameOrEmail,
      password: password,
      role: role,
    );

    if (authenticatedUser == null) {
      _currentUser = null;
      _errorMessage = 'Invalid credentials for the selected role.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _currentUser = authenticatedUser;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }
}

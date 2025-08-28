import 'package:flutter/material.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final Map<String, Map<String, String>> _users = {};
  String? _currentEmail;

  String? register({required String email, required String password, required String phone}) {
    if (_users.containsKey(email)) return 'Email already registered';
    _users[email] = {"password": password, "phone": phone};
    return null;
  }

  String? login({required String email, required String password}) {
    final user = _users[email];
    if (user == null) return 'No account found for that email';
    if (user["password"] != password) return 'Incorrect password';
    _currentEmail = email;
    return null;
  }

  String? get currentEmail => _currentEmail;
  String? get currentPhone => _users[_currentEmail]?["phone"];
  void logout() => _currentEmail = null;
}

class AuthProvider extends InheritedWidget {
  final AuthService auth;
  const AuthProvider({super.key, required this.auth, required super.child});

  static AuthService of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<AuthProvider>();
    assert(provider != null, 'AuthProvider not found in context');
    return provider!.auth;
  }

  @override
  bool updateShouldNotify(AuthProvider oldWidget) => false;
}

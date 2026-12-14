import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/user_model.dart';

class UserProvider with ChangeNotifier {
  final Map<String, UserModel> _users = {};
  UserModel? _userModel;

  UserModel? get getUserModel => _userModel;

  void login(UserModel user) {
    final email = user.userEmail.toLowerCase();
    _users.putIfAbsent(email, () => user);
    _userModel = _users[email];
    notifyListeners();
  }

  bool emailInUse(String email) {
    return _users.containsKey(email.trim().toLowerCase());
  }

  void updateProfile(String name, String email) {
    final user = _userModel;
    if (user == null) return;
    _users.remove(user.userEmail.toLowerCase());
    user.userName = name.trim();
    user.userEmail = email.trim();
    _users[user.userEmail.toLowerCase()] = user;
    notifyListeners();
  }

  void logout() {
    _userModel = null;
    notifyListeners();
  }
}

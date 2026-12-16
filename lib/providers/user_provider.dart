import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/user_model.dart';

class UserProvider with ChangeNotifier {
  final Map<String, UserModel> _users = {};
  UserModel? _userModel;

  UserModel? get getUserModel => _userModel;

  List<UserModel> get users => _users.values.toList();

  void changeAccess(UserModel user, bool active) {
    user.isActive = active;
    notifyListeners();
  }

  bool login(UserModel user) {
    final email = user.userEmail.toLowerCase();
    if (isDeactivated(email)) return false;
    _users.putIfAbsent(email, () => user);
    _userModel = _users[email];
    notifyListeners();
    return true;
  }

  bool isDeactivated(String email) {
    return _users[email.trim().toLowerCase()]?.isActive == false;
  }

  bool emailInUse(String email) {
    return _users.containsKey(email.trim().toLowerCase());
  }

  void updateProfile(String name, String email, {UserModel? account}) {
    final user = account ?? _userModel;
    if (user == null) return;
    _users.remove(user.userEmail.toLowerCase());
    user.userName = name.trim();
    user.userEmail = email.trim();
    _users[user.userEmail.toLowerCase()] = user;
    notifyListeners();
  }

  void updatePhoto(Uint8List image) {
    if (_userModel == null) return;
    _userModel!.profileImageBytes = image;
    notifyListeners();
  }

  void logout() {
    _userModel = null;
    notifyListeners();
  }
}

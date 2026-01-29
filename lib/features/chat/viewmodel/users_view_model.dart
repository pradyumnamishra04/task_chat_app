import 'package:flutter/material.dart';
import '../../../core/models/user_model/user_model.dart';

class UsersViewModel extends ChangeNotifier {
  final List<UserModel> _users = [];

  List<UserModel> get users => _users;

  void addUser() {
    final name = "User ${_users.length + 1}";
    _users.add(UserModel(fullName: name, id: 0, username: ''));
    notifyListeners();
  }
}

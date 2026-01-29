import 'package:flutter/foundation.dart';

import '../models/message_model/message_model.dart';
import '../models/user_model/user_model.dart';

class AppState extends ChangeNotifier {
  final List<UserModel> _users = [];
  final Map<int, List<MessageModel>> _chats = {};

  List<UserModel> get users => List.unmodifiable(_users);

  List<MessageModel> messagesFor(int userId) {
    return _chats[userId] ?? [];
  }

  void addUser() {
    final id = _users.length + 1;
    final name = 'User $id';
    final user = UserModel(id: id, username: 'user$id', fullName: name);
    _users.add(user);
    notifyListeners();
  }

  void addMessage(int userId, MessageModel message) {
    final list = _chats.putIfAbsent(userId, () => []);
    list.add(message);
    notifyListeners();
  }

  String? lastMessageFor(int userId) {
    final list = _chats[userId];
    if (list == null || list.isEmpty) return null;
    return list.last.text;
  }
}

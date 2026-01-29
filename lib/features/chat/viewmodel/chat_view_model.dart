import 'package:flutter/material.dart';

import '../../../core/models/message_model/message_model.dart';
import '../repository/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatRepository repository;

  ChatViewModel(this.repository);

  final List<MessageModel> _messages = [];

  List<MessageModel> get messages => _messages;

  Future<void> sendMessage(String text) async {
    messages.add(MessageModel(text: text, isSender: true, time: "10:33 AM"));

    notifyListeners();

    final receiverMessage = await repository.fetchReceiverMessage();

    messages.add(
      MessageModel(text: receiverMessage, isSender: false, time: "10:34 AM"),
    );

    notifyListeners();
  }
}

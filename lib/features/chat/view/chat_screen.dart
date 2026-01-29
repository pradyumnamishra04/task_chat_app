import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/api/dio_client.dart';
import '../../../core/models/message_model/message_model.dart';
import '../../../core/models/user_model/user_model.dart';
import '../../../core/providers/app_state.dart';
import 'widgets/sender_bubble.dart';
import 'widgets/receiver_bubble.dart';

class ChatScreen extends StatefulWidget {
  final UserModel user;

  const ChatScreen({super.key, required this.user});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  Future<void> fetchReceiverMessage() async {
    final response = await DioClient.dio.get("comments?limit=1");

    final text = response.data['comments'][0]['body'];

    final app = context.read<AppState>();
    app.addMessage(
      widget.user.id,
      MessageModel(text: text, isSender: false, time: ''),
    );
  }

  void sendMessage() {
    if (controller.text.isEmpty) return;

    final app = context.read<AppState>();
    app.addMessage(
      widget.user.id,
      MessageModel(text: controller.text, isSender: true, time: ''),
    );

    controller.clear();

    fetchReceiverMessage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.user.fullName)),

      body: Column(
        children: [
          Expanded(
            child: Builder(
              builder: (context) {
                final app = context.watch<AppState>();
                final messages = app.messagesFor(widget.user.id);

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: messages.length,
                  itemBuilder: (_, index) {
                    final msg = messages[index];

                    return msg.isSender
                        ? SenderBubble(text: msg.text, initial: 'M')
                        : ReceiverBubble(
                            text: msg.text,
                            initial: widget.user.fullName[0],
                          );
                  },
                );
              },
            ),
          ),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "Type message...",
                    contentPadding: EdgeInsets.all(12),
                  ),
                ),
              ),
              IconButton(icon: const Icon(Icons.send), onPressed: sendMessage),
            ],
          ),
        ],
      ),
    );
  }
}

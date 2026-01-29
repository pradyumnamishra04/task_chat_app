import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/app_state.dart';
import '../../../core/models/user_model/user_model.dart';
import 'chat_screen.dart';

class ChatHistoryTab extends StatelessWidget {
  const ChatHistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();

    return ListView.builder(
      itemCount: app.users.length,
      itemBuilder: (_, index) {
        final UserModel user = app.users[index];
        final last = app.lastMessageFor(user.id) ?? '';

        return ListTile(
          leading: CircleAvatar(child: Text(user.fullName[0])),
          title: Text(user.fullName),
          subtitle: Text(last),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatScreen(user: user)),
            );
          },
        );
      },
    );
  }
}

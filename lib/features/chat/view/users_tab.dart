import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/app_state.dart';
import 'chat_screen.dart';

class UsersTab extends StatelessWidget {
  const UsersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const _UsersView();
  }
}

class _UsersView extends StatelessWidget {
  const _UsersView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AppState>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          vm.addUser();

          final name = "User ${vm.users.length}";
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("User added: $name")),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: vm.users.length,
        itemBuilder: (_, index) {
          final user = vm.users[index];

          return ListTile(
            leading: CircleAvatar(child: Text(user.fullName[0])),
            title: Text(user.fullName),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ChatScreen(user: user)),
              );
            },
          );
        },
      ),
    );
  }
}

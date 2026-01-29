import 'package:flutter/material.dart';

class ReceiverBubble extends StatelessWidget {
  final String text;
  final String initial;

  const ReceiverBubble({super.key, required this.text, required this.initial});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(child: Text(initial)),
        const SizedBox(width: 8),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(text),
        ),
      ],
    );
  }
}

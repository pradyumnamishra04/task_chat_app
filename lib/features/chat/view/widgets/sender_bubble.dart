import 'package:flutter/material.dart';

class SenderBubble extends StatelessWidget {
  final String text;
  final String initial;

  const SenderBubble({super.key, required this.text, required this.initial});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(text, style: const TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(width: 8),
        CircleAvatar(child: Text(initial)),
      ],
    );
  }
}

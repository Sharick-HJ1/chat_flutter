import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/message_entitie.dart';

class MyMessageBubble extends StatelessWidget {
  final Message messageText;
  const MyMessageBubble({super.key, required this.messageText});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              messageText.text,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        SizedBox(height: 5),
      ],
    );
  }
}

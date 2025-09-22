import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/message_entitie.dart';
import 'package:flutter_application_1/presentation/providers/chat_provider.dart';
import 'package:flutter_application_1/presentation/widget/my_message.dart';
import 'package:flutter_application_1/presentation/widget/shared/message_fiel_box.dart'
    show MessageBox;
import 'package:flutter_application_1/presentation/widget/you_message.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // un gris suave de fondo
      appBar: AppBar(
        backgroundColor: Colors.teal, // cambié el color principal
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://i.pravatar.cc/150?img=5', // avatar de prueba más ligero
            ),
          ),
        ),
        title: const Text(
          'Chat del amor',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromWho == FromWho.hers)
                      ? HerMessageBubble(messageHer: message)
                      : MyMessageBubble(messageText: message);
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade300, width: 1),
                ),
              ),
              child: MessageBox(
                onValue: (value) => chatProvider.sendMessage(value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

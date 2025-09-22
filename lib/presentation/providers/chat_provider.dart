import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/helpers/get_yes_no_answer.dart';
import 'package:flutter_application_1/domain/entities/message_entitie.dart'
    show Message, FromWho;

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messageList = [
    Message(text: 'Bienvenido al chat', fromWho: FromWho.mys),
    Message(text: 'Te encuentras bien?', fromWho: FromWho.mys),
  ];

  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;

    final newMessage = Message(text: text, fromWho: FromWho.mys);
    messageList.add(newMessage);

    if (text.endsWith("?")) {
      await herReply();
    }
    notifyListeners();
    movelScrollToBottom();
  }

  Future<void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messageList.add(herMessage);
    notifyListeners();
    movelScrollToBottom();
  }

  Future<void> movelScrollToBottom() async {
    await Future.delayed(Duration(microseconds: 100));
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(microseconds: 250),
      curve: Curves.easeInExpo,
    );
  }
}

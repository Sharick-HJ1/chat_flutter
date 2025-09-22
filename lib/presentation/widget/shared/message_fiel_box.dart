import 'package:flutter/material.dart';

class MessageBox extends StatelessWidget {
  final ValueChanged<String> onValue;

  const MessageBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    //Permite controlar el texto del TextField
    final textController = TextEditingController();
    final focusNode = FocusNode();
    final outlineInput = UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(40),
    );

    return TextFormField(
      focusNode: focusNode,
      decoration: InputDecoration(
        hintText: 'Escribe un mensaje',
        filled: true,
        focusedBorder: outlineInput,
        enabledBorder: outlineInput,
        suffixIcon: IconButton(
          onPressed: () {
            final textValue = textController.value.text;
            onValue(textValue);
            textController.clear();
          },
          icon: Icon(Icons.send_outlined),
        ),
      ),
      controller: textController,
      onFieldSubmitted: (value) {
        onValue(value);
        textController.clear();
        focusNode.requestFocus();
      },
    );
  }
}

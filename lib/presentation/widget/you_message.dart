import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/message_entitie.dart';

class HerMessageBubble extends StatelessWidget {
  final Message messageHer;

  const HerMessageBubble({super.key, required this.messageHer});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              messageHer.text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),

        SizedBox(height: 5),
        _ImageBuble(messageHer.imageUrl!),
        SizedBox(height: 15),
      ],
    );
  }
}

class _ImageBuble extends StatelessWidget {
  final String urlImage;
  const _ImageBuble(this.urlImage);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        urlImage,
        width: size.width * 0.7,
        height: 150,
        fit: BoxFit.cover,

        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: const Text('Cargando...'),
          );
        },
      ),
    );
  }
}

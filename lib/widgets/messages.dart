import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isIncoming;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isIncoming,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isIncoming
          ? Alignment.centerLeft
          : Alignment.centerRight,

      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),

        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isIncoming
              ? const Color(0xFF168C4B)
              : const Color(0xFF232D36),

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isIncoming ? 0 : 16),
            topRight: Radius.circular(isIncoming ? 16 : 0),
            bottomLeft: const Radius.circular(16),
            bottomRight: const Radius.circular(16),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
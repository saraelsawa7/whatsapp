import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;

  const InputBar({
    super.key,
    required this.onSendMessage,
  });

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {

  final TextEditingController controller =
  TextEditingController();

  void sendMessage() {
    String text = controller.text.trim();

    if (text.isNotEmpty) {
      widget.onSendMessage(text);
      controller.clear();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF181818),

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),

      child: Row(
        children: [

          // Text Field

          Expanded(
            child: TextField(
              controller: controller,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),

              decoration: InputDecoration(
                hintText: 'Type a Message...',
                hintStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),

                prefixIcon: const Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                ),

                suffixIcon: IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(
                    Icons.send,
                    color: Colors.white,
                  ),
                ),

                contentPadding:
                const EdgeInsets.symmetric(vertical: 12),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Color(0xFF168C4B),
                    width: 1,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Color(0xFF168C4B),
                    width: 1,
                  ),
                ),
              ),

              onSubmitted: (_) => sendMessage(),
            ),
          ),

          const SizedBox(width: 10),

          // Microphone Button

          Container(
            width: 46,
            height: 46,

            decoration: const BoxDecoration(
              color: Color(0xFF168C4B),
              shape: BoxShape.circle,
            ),

            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.mic,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
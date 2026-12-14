import 'package:flutter/material.dart';
import '../widgets/app_bar.dart';
import '../widgets/messages.dart';
import '../widgets/input_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  final List<Map<String, dynamic>> messages = [
    {
      'text': 'Hey!',
      'isIncoming': true,
    },
    {
      'text': 'Hello! How are you?',
      'isIncoming': false,
    },
    {
      'text':
      'Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!',
      'isIncoming': true,
    },
    {
      'text': 'That is so true!',
      'isIncoming': false,
    },
    {
      'text': 'Sometimes the little things matter the most.',
      'isIncoming': true,
    },
    {
      'text': 'I totally agree with you!',
      'isIncoming': false,
    },
  ];

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      messages.add({
        'text': text,
        'isIncoming': false,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),

      body: SafeArea(
        child: Column(
          children: [

            // App Bar

            const AppBarWidget(),

            // Chat Body

            Expanded(
              child: Stack(
                children: [

                  // Background

                  Positioned.fill(
                    child: Opacity(
                      opacity: 0.07,
                      child: GridView.builder(
                        physics:
                        const NeverScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 20,
                        ),
                        itemCount: 80,
                        itemBuilder: (context, index) {
                          final icons = [
                            Icons.favorite_border,
                            Icons.chat_bubble_outline,
                            Icons.camera_alt_outlined,
                            Icons.music_note,
                            Icons.star_border,
                            Icons.phone_outlined,
                            Icons.sentiment_satisfied_alt,
                            Icons.wifi,
                          ];

                          return Icon(
                            icons[index % icons.length],
                            color: Colors.white,
                            size: 25,
                          );
                        },
                      ),
                    ),
                  ),

                  // Messages

                  ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 15,
                    ),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return MessageBubble(
                        text: messages[index]['text'],
                        isIncoming:
                        messages[index]['isIncoming'],
                      );
                    },
                  ),
                ],
              ),
            ),

            // Input Bar

            InputBar(
              onSendMessage: sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
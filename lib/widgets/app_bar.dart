import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      color: const Color(0xFF168C4B),

      padding: const EdgeInsets.symmetric(
        horizontal: 12,
      ),

      child: Row(
        children: [

          // Profile Picture

          const CircleAvatar(
            radius: 21,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              color: Color(0xFF168C4B),
              size: 27,
            ),
          ),

          const SizedBox(width: 10),

          // User Name

          const Expanded(
            child: Text(
              'User Name',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Voice Call

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.call,
              color: Colors.white,
            ),
          ),

          // Video Call

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.videocam,
              color: Colors.white,
            ),
          ),

          // More Options

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
// File: lib/chat_history.dart
import 'package:flutter/material.dart';

class ChatHistoryScreen extends StatelessWidget {
  const ChatHistoryScreen({super.key});

  static const Color brandYellow = Color(0xFFD9F104); // Top bar color
  static const Color tileColor = Color(0xFFF5F5F5);    // Light decent grey

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // -------- APP BAR --------
      appBar: AppBar(
        backgroundColor: brandYellow,
        elevation: 0,
        title: const Text(
          "Chat History",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
        child: Column(
          children: [
            _chatTile(
              context: context,
              name: "John Smith",
              message: "Hi How are you doing?",
              date: "Nov 15",
            ),

            const SizedBox(height: 14),

            _chatTile(
              context: context,
              name: "Alina Khan",
              message: "Ok, we'll meet soon",
              date: "Nov 10",
            ),

            const SizedBox(height: 14),

            _chatTile(
              context: context,
              name: "Amir Arshad",
              message: "Email me the report",
              date: "Nov 10",
            ),
          ],
        ),
      ),
    );
  }

  // -------- CHAT TILE WITH CLICK FUNCTION --------
  Widget _chatTile({
    required BuildContext context,
    required String name,
    required String message,
    required String date,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(
              userName: name,
            ),
          ),
        );
      },

      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: tileColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.09),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Row(
          children: [
            const CircleAvatar(
              radius: 26,
              backgroundImage: AssetImage("assets/chat_avatar.png"),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              date,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// ========================================================
//              UPDATED CHAT DETAIL SCREEN
// ========================================================
class ChatDetailScreen extends StatelessWidget {
  final String userName;

  const ChatDetailScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      appBar: AppBar(
        title: Text(userName),
        backgroundColor: const Color(0xFFD9F104),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      body: Column(
        children: [
          // ---------------- CHAT MESSAGES ----------------
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _leftBubble("Hey! How are you?"),
                const SizedBox(height: 10),

                _rightBubble("I’m good, how about you?"),
                const SizedBox(height: 10),

                _leftBubble("I'm doing well. Did you finish the task?"),
                const SizedBox(height: 10),

                _rightBubble("Yes! I’ll send it to you in a bit."),
                const SizedBox(height: 10),

                _leftBubble("Perfect! Thank you."),
              ],
            ),
          ),

          // ---------------- INPUT BOX ----------------
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Type a message...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFFD9F104),
                  child: const Icon(Icons.send, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // LEFT MESSAGE (Other Person)
  Widget _leftBubble(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 4,
            )
          ],
        ),
        child: Text(text, style: const TextStyle(fontSize: 14)),
      ),
    );
  }

  // RIGHT MESSAGE (You)
  Widget _rightBubble(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: BoxDecoration(
          color: const Color(0xFFD9F104),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 4,
            )
          ],
        ),
        child: Text(text,
            style: const TextStyle(fontSize: 14, color: Colors.black)),
      ),
    );
  }
}

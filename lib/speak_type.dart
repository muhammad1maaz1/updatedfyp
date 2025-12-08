import 'package:flutter/material.dart';

class SpeakTypeScreen extends StatefulWidget {
  const SpeakTypeScreen({super.key});

  @override
  State<SpeakTypeScreen> createState() => _SpeakTypeScreenState();
}

class _SpeakTypeScreenState extends State<SpeakTypeScreen> {
  static const Color brandYellow = Color(0xFFFFD400);
  static const Color screenBg = Colors.white;

  final TextEditingController messageController = TextEditingController();

  String lastMessage = "Hi! How are you doing?";

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    setState(() {
      lastMessage = messageController.text.trim();
      messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBg,
      appBar: AppBar(
        backgroundColor: brandYellow,
        elevation: 0,
        title: const Text(
          "Speak or Type",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
          child: Column(
            children: [
              // ---------------- Avatar ----------------
              Center(
                child: Image.asset(
                  'assets/images/user_screen_avatar.png',
                  height: 240,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 200),
              // 🔥 Previous Chat moved FURTHER DOWN


              // ---------------- Previous Chat Card ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: brandYellow.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Previous Chat",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),

                    Text(
                      lastMessage,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 45),
              // 🔥 Message box raised slightly upward (previously 100 → now 60)


              // ---------------- Message Input + Send + Mic ----------------
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 4,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: messageController,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Message",
                                hintStyle: TextStyle(color: Colors.black54),
                              ),
                            ),
                          ),

                          GestureDetector(
                            onTap: sendMessage,
                            child: const Icon(
                              Icons.send,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Mic Button
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: brandYellow,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.mic, color: Colors.black),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

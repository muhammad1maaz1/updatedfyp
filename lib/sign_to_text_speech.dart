import 'package:flutter/material.dart';

class SignToTextSpeechScreen extends StatefulWidget {
  const SignToTextSpeechScreen({super.key});

  @override
  State<SignToTextSpeechScreen> createState() =>
      _SignToTextSpeechScreenState();
}

class _SignToTextSpeechScreenState extends State<SignToTextSpeechScreen> {
  static const Color brandYellow = Color(0xFFFFD400);

  /// Conversation from camera-recognition
  String conversationText = "Camera output will appear here...";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: brandYellow,
        elevation: 0,
        title: const Text(
          "Sign to Text/Speech",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 25, 18, 35),
          child: Column(
            children: [

              // ---------------------------------------------------
              //                     CAMERA BOX
              // ---------------------------------------------------
              Container(
                height: 320, // ⬅ Increased height
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Center(
                  child: Icon(Icons.camera_alt,
                      size: 85, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 70), // ⬅ Camera moved slightly down

              // ---------------------------------------------------
              //                     CHAT BOX
              // ---------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  conversationText,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 85), // ⬅ Buttons moved slightly up

              // ---------------------------------------------------
              //          RECORD SIGNS + PLAY SPEECH BUTTONS
              // ---------------------------------------------------
              Row(
                children: [
                  // ---------- Record Signs ----------
                  Expanded(
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: brandYellow.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 6,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Record Signs",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  // ---------- Play Speech ----------
                  Expanded(
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: brandYellow,
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.18),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Play as Speech",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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

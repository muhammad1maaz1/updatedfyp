import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:camera/camera.dart';

class SignToTextSpeechScreen extends StatefulWidget {
  const SignToTextSpeechScreen({super.key});

  @override
  State<SignToTextSpeechScreen> createState() =>
      _SignToTextSpeechScreenState();
}

class _SignToTextSpeechScreenState extends State<SignToTextSpeechScreen> {
  static const Color brandYellow = Color(0xFFFFD400);

  String conversationText = "Camera output will appear here...";

  CameraController? _cameraController;
  Future<void>? _initializeCameraFuture;

  bool isRecording = false;

  // ---------------- CAMERA PERMISSION ----------------
  Future<void> requestCameraPermission() async {
    PermissionStatus status = await Permission.camera.request();

    if (status.isGranted) {
      startCamera();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camera permission denied")),
      );
    }
  }

  // ---------------- START CAMERA ----------------
  Future<void> startCamera() async {
    final cameras = await availableCameras();
    final firstCamera = cameras.first;

    _cameraController = CameraController(
      firstCamera,
      ResolutionPreset.medium,
    );

    _initializeCameraFuture = _cameraController!.initialize();

    setState(() {
      isRecording = true;
    });
  }

  // ---------------- STOP CAMERA ----------------
  Future<void> stopCamera() async {
    await _cameraController?.dispose();

    setState(() {
      _cameraController = null;
      isRecording = false;
    });
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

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

              // ---------------- CAMERA BOX ----------------
              Container(
                height: 320,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: isRecording
                    ? FutureBuilder(
                  future: _initializeCameraFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.done) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: CameraPreview(_cameraController!),
                      );
                    } else {
                      return const Center(
                          child: CircularProgressIndicator());
                    }
                  },
                )
                    : const Center(
                  child: Icon(
                    Icons.camera_alt,
                    size: 85,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 70),

              // ---------------- CHAT BOX ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  conversationText,
                  style: const TextStyle(fontSize: 14),
                ),
              ),

              const SizedBox(height: 60),

              // ---------------- BUTTONS ----------------
              Row(
                children: [

                  // RECORD / STOP BUTTON
                  Expanded(
                    child: GestureDetector(
                      onTap: isRecording
                          ? stopCamera
                          : requestCameraPermission,
                      child: Container(
                        height: 58,
                        decoration: BoxDecoration(
                          color: isRecording
                              ? Colors.redAccent
                              : brandYellow.withOpacity(0.35),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Center(
                          child: Text(
                            isRecording
                                ? "Stop Recording"
                                : "Record Signs",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  // PLAY SPEECH
                  Expanded(
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: brandYellow,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: const Center(
                        child: Text(
                          "Play as Speech",
                          style: TextStyle(
                            fontSize: 15,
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

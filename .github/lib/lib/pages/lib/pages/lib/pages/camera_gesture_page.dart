
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import '../services/tts_service.dart';

class CameraGesturePage extends StatefulWidget {
  const CameraGesturePage({super.key});
  @override
  State<CameraGesturePage> createState() => _CameraGesturePageState();
}

class _CameraGesturePageState extends State<CameraGesturePage> {
  late CameraController _controller;
  late Interpreter _interpreter;
  bool _loading = true;
  String _gesture = "No gesture detected";
  final tts = TTSService();

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final cameras = await availableCameras();
    _controller = CameraController(cameras.first, ResolutionPreset.medium);
    await _controller.initialize();
    _interpreter = await Interpreter.fromAsset('models/hand_gesture.tflite');
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _controller.dispose();
    _interpreter.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('AI Hand Gesture Detection')),
      body: Column(
        children: [
          Expanded(child: CameraPreview(_controller)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              _gesture,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../services/tts_service.dart';

class TouchGesturePage extends StatefulWidget {
  const TouchGesturePage({super.key});
  @override
  State<TouchGesturePage> createState() => _TouchGesturePageState();
}

class _TouchGesturePageState extends State<TouchGesturePage> {
  String feedback = "Try tap, double tap, swipe, or pinch!";
  double scale = 1.0;
  Offset offset = Offset.zero;
  final tts = TTSService();

  void update(String msg) {
    setState(() => feedback = msg);
    tts.speak(msg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Touch Gestures")),
      body: Center(
        child: GestureDetector(
          onTap: () => update("Single tap detected"),
          onDoubleTap: () => update("Double tap detected"),
          onLongPress: () => update("Long press detected"),
          onPanUpdate: (details) => setState(() => offset += details.delta),
          onScaleUpdate: (details) =>
              setState(() => scale = details.scale.clamp(0.5, 3.0)),
          child: Transform.translate(
            offset: offset,
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: 200,
                height: 200,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  feedback,
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

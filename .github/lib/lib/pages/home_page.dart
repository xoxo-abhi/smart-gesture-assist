
import 'package:flutter/material.dart';
import 'touch_gesture_page.dart';
import 'camera_gesture_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Gesture Assist')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.touch_app),
              label: const Text('Touch Gestures'),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const TouchGesturePage()));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text('AI Hand Gestures'),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CameraGesturePage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

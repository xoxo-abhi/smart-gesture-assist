
import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const SmartGestureAssist());
}

class SmartGestureAssist extends StatelessWidget {
  const SmartGestureAssist({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Gesture Assist',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

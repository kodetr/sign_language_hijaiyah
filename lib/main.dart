import 'package:flutter/material.dart';
import 'package:sign_language_hijaiyah/presentation/screens/camera_inference_screen.dart';
import 'package:sign_language_hijaiyah/presentation/screens/single_image_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sign Language Hijaiyah',
      home: CameraInferenceScreen(),
    );
  }
}

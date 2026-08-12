import 'package:flutter/material.dart';
import 'package:mushaf/welcome_screen.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      primarySwatch: Colors.teal,
    ),
    home: WelcomeScreen(), // نقطة البداية هي قائمة السور
  ));
}
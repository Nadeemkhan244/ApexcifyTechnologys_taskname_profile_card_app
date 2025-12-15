import 'package:flutter/material.dart';
import 'package:flutter/profile_screen.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Inter', // Using system font, you can add custom font
      ),
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}
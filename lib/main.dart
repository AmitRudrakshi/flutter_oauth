import 'package:flutter/material.dart';
import 'package:google_fb_signin/src/signin_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Google/Facebook Signin',
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFF8BC34A)),
      home: const SigninScreen(),
    );
  }
}

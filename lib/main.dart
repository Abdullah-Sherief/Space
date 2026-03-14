import 'package:flutter/material.dart';
import 'package:space/screens/screen_one.dart';
import 'package:space/screens/screen_zero.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: (ScreenZero(

      )

      ),

    );
  }
}
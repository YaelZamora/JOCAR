import 'package:flutter/material.dart';
import 'package:jocar_web/screens/home_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JOCAR',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

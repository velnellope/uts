import 'package:flutter/material.dart';
import 'pages/first.dart';

void main() {
  runApp(const TalkademyApp());
}

class TalkademyApp extends StatelessWidget {
  const TalkademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(primarySwatch: Colors.pink);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TALKADEMY',
      theme: base.copyWith(
        colorScheme: base.colorScheme.copyWith(primary: Colors.pink.shade600),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFd45f6b)),
        scaffoldBackgroundColor: const Color(0xFFF8EEF3),
      ),
      home: const FirstPage(), // halaman pertama (login)
    );
  }
}

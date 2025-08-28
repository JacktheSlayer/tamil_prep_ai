import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  static const _apiKey = '-'; // Get this from Google Console

  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tamil Technical Chatbot',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const ChatScreen(apiKey: _apiKey),
    );
  }
}

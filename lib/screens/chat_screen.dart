import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../services/chatbot_service.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  final String apiKey;

  const ChatScreen({required this.apiKey, Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late ChatbotService _chatbotService;
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  bool _isWaiting = false;

  @override
  void initState() {
    super.initState();
    _chatbotService = ChatbotService(widget.apiKey);
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          id: UniqueKey().toString(),
          text: text,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _isWaiting = true;
      _controller.clear();
    });

    final reply = await _chatbotService.getResponse(text);

    setState(() {
      _messages.add(
        ChatMessage(
          id: UniqueKey().toString(),
          text: reply,
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
      _isWaiting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tamil Technical Chatbot')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[_messages.length - 1 - index];
                return MessageBubble(message: msg.text, isUser: msg.isUser);
              },
            ),
          ),
          if (_isWaiting) const LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText:
                          'உங்கள் கேள்வியை தமிழ் அல்லது ஆங்கிலத்தில் உள்ளிடவும்...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StorageService {
  static final List<String> _chatHistory = [];

  void saveMessage(String message) {
    _chatHistory.add(message);
  }

  List<String> getChatHistory() {
    return List.unmodifiable(_chatHistory); // returns immutable List<String>
  }
}

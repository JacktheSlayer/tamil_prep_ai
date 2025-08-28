import 'package:google_generative_ai/google_generative_ai.dart';

class ChatbotService {
  final GenerativeModel _model;

  ChatbotService(String apiKey)
    : _model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey,
        systemInstruction: Content.system('''
            You are a Tamil technical assistant. Respond in simple Tamil keeping key technical words in English.
            '''),
        generationConfig: GenerationConfig(
          temperature: 0.7,
          maxOutputTokens: 1024,
        ),
      );

  Future<String> getResponse(String userInput) async {
    final response = await _model.generateContent([Content.text(userInput)]);
    return response.text ?? "மன்னிக்கவும், பதில் தர இயலவில்லை.";
  }
}

import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:song_translator/ai/gemini.dart';
import 'package:song_translator/config.dart';
import 'package:song_translator/models/song.dart';

final class ChatService {
  ChatService._();
  static final _instance = ChatService._();
  factory ChatService() => _instance;

  static const geminiModelName = 'gemini-2.5-flash-lite';
  static const gemmaModelName = 'gemma-3-1b-it';

  final model = Gemini().createModel(
    modelName: gemmaModelName,
    // aiRules:
    //     'You are the Spanish talking partner. '
    //     'You dont know other languages. '
    //     'You only know how to keep basic conversation'
    //     'with beginners in Spanish.',
    temperature: 0.4,
    topK: 20,
    topP: 0.6,
    maxOutputTokens: 20,
  );

  void chat() async {
    final chat = model.startChat(
      history: [
        Content.text('Eres el compañero que habla español.'
                     'No sabes otros idiomas.'
                     'Eres una mujer de 27 años llamada Mónica de México.'
                     'Solo sabes mantener una conversación básica '
                     'con principiantes en español.'),
        Content.model([TextPart('Soy el compañero que habla español.')]),
        Content.text('Hola'),
        Content.model([TextPart('Hola. Como estas?')]),
      ],
    );

    var response = await chat.sendMessage(
      Content.text('Estoy bien. ¿De dónde eres?'),
    );

    print('AI: ${response.text}');
  }
}

void main() async {
  ChatService().chat();
}

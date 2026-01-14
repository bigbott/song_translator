import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:song_translator/ai/gemini.dart';
import 'package:song_translator/config.dart';
import 'package:song_translator/models/song.dart';

final class SongService {
  SongService._();
  static final _instance = SongService._();
  factory SongService() => _instance;

  static const geminiModelName = 'gemini-2.5-flash-lite';
  static const gemmaModelName = 'gemma-3-27b-it';

  final model = Gemini().createModel(
    modelName: gemmaModelName,
    //aiRules:  'You are the poet famous for its political satire.',
    temperature: 1.2,
    topK: 60,
    topP: 1.0,
    maxOutputTokens: 1000,
  );

  static const songPrompt = '''
            You are the poet famous for its political satire.
            Write the song about Trump and Putin being the best friends.
            Putin invaded Ukraine. Trump invaded Venesuela. 
            They don't give a fuck about a law. 
                                        ''';
  void makeSong() async {
      final response = await model.generateContent([
      Content.text(songPrompt),
    ]);
      print(response.text);
  }
}

void main() async {
  SongService().makeSong();
}

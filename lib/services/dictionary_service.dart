import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:song_translator/ai/gemini.dart';
import 'package:song_translator/config.dart';
import 'package:song_translator/models/song.dart';

final class DictionaryService {
  DictionaryService._();
  static final _instance = DictionaryService._();
  factory DictionaryService() => _instance;

  static const geminiModelName = 'gemini-2.5-flash-lite';
  static const gemmaModelName = 'gemma-3-27b-it';

  final model = Gemini().createModel(
    modelName: gemmaModelName,
   // aiRules: 'You are translator from English to Russian',
    temperature: 0.5,
    topK: 20,
    topP: 0.8,
    maxOutputTokens: 500,
  );

  static const dictionaryEntryPrompt =
      '''
              'You are translator from ${SongConfig.sourceLanguage}
               to ${SongConfig.targetLanguage}.'
               Create ${SongConfig.sourceLanguage} 
               to ${SongConfig.targetLanguage} dictionary 
               entry for the word "{WORD}" in the 
               context of the sentence "{SENTENCE}". 
               The example sentence should be as short 
               and simple as possible using the most common words. 
               The example sentence should be different 
               from the context SENTENCE.
               Format of the result (JSON):
               {
                 "word": "",
                 "translation": "",
                 "transcription": "",
                 "transliteration": "",
                 "partOfSpeech": "",
                 "example": "",
                 "exampleTranslation": ""
               } 
               Examples:
               {
                 "word": "red",
                 "translation": "красный",
                 "transcription": "[red]",
                 "transliteration": "[рэд]",
                 "partOfSpeech": "adjective",
                 "example": "This car is red.",
                 "exampleTranslation": "Эта машина красная."
               }
               {
                 "word": "car",
                 "translation": "машина",
                 "transcription": "[kɑːr]",
                 "transliteration": "[ка]",
                 "partOfSpeech": "noun",
                 "example": "She has a new car.",
                 "exampleTranslation": "У нее новая машина."
               }

                                        ''';

  //  Song addDictionary(Song song) {


  //  }

  Future<String> makeEntry(String word, String sentence) async {
    var promptText = dictionaryEntryPrompt
        .replaceFirst('{WORD}', word)
        .replaceFirst('{SENTENCE}', sentence);
    print(promptText);

    final response = await model.generateContent([
      Content.text(promptText),
    ]);
    print(response.text);
    return response.text!;
  }
}

void main() async {
  DictionaryService().makeEntry('bad', 'she is a bad girl');
}

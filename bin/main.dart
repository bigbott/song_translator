import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:song_translator/firebase_options.dart';
import 'package:song_translator/song_translator.dart' as song_translator;

void main(List<String> arguments) async{
   await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
}

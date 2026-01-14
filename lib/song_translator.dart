import 'dart:io';

import 'package:song_translator/config.dart';
import 'package:song_translator/services/dictionary_service.dart';
import 'package:song_translator/services/image_service.dart';
import 'package:song_translator/services/json_file_service.dart';
import 'package:song_translator/services/text_file_service.dart';
import 'package:song_translator/services/translation_service.dart';

import 'models/song.dart';

final class SongTranslator {
  final DictionaryService dictionaryService;
  final ImageService imageService;
  final JsonFileService jsonFileService;
  final TextFileService textFileService;
  final TranslationService translationService;

  SongTranslator({
    required this.dictionaryService,
    required this.imageService,
    required this.jsonFileService,
    required this.textFileService,
    required this.translationService,
  });

  void run() {
    List<String> lines = File(
      SongConfig.workingDir + SongConfig.textFileName,
    ).readAsLinesSync();

    List<String> translatedLines = File(
      SongConfig.workingDir + SongConfig.translationFileName,
    ).readAsLinesSync();

     var song = Song(
       title: SongConfig.title,
       translatedTitle: SongConfig.translatedTitle, 
       lines: lines, 
       translatedLines: translatedLines, 
       youtubeLink: SongConfig.youtubeLink,
       dictionary: [],

     ); 
  }
}

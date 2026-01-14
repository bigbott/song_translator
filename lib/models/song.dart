
import 'package:song_translator/models/dictionary_entry.dart';

class Song {
    final String title;
    final String translatedTitle;
    final String youtubeLink;
    final List<String> lines;
    final List<String> translatedLines;
    final List<DictionaryEntry> dictionary;

    Song({
        required this.title,
        required this.translatedTitle,
        required this.youtubeLink,
        required this.lines,
        required this.translatedLines,
        required this.dictionary, 
        
    });

    Song copyWith({
        String? title,
        String? translatedTitle,
        String? youtubeLink,
        List<String>? lines,
        List<String>? translatedLines,
        List<DictionaryEntry>? dictionary,
    }) => 
        Song(
            title: title ?? this.title,
            translatedTitle: translatedTitle ?? this.translatedTitle,
            youtubeLink: youtubeLink ?? this.youtubeLink,
            lines: lines ?? this.lines,
            translatedLines: translatedLines ?? this.translatedLines,
            dictionary: dictionary ?? this.dictionary,
        );
}

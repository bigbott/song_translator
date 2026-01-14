class DictionaryEntry {
    String word;
    String translation;
    String transcription;
    String transliteration;
    String partOfSpeech;
    String example;
    String exampleTranslation;

    DictionaryEntry({
        required this.word,
        required this.translation,
        required this.transcription,
        required this.transliteration,
        required this.partOfSpeech,
        required this.example,
        required this.exampleTranslation,
    });

    DictionaryEntry copyWith({
        String? word,
        String? translation,
        String? transcription,
        String? transliteration,
        String? partOfSpeech,
        String? example,
        String? exampleTranslation,
    }) => 
        DictionaryEntry(
            word: word ?? this.word,
            translation: translation ?? this.translation,
            transcription: transcription ?? this.transcription,
            transliteration: transliteration ?? this.transliteration,
            partOfSpeech: partOfSpeech ?? this.partOfSpeech,
            example: example ?? this.example,
            exampleTranslation: exampleTranslation ?? this.exampleTranslation,
        );
}

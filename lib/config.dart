abstract final class SongConfig {
  SongConfig._();

  static const sourceLanguage = 'English';
  static const targetLanguage = 'Russian';

  static const title = 'Lizzy bad girl';
  static const translatedTitle = 'Лизи плохая девочка';

   static const youtubeLink = '';

  static const workingDir = 'F:/A SONGS CHANNELS/АНГЛИЙСКИЙ С ПЕСНЕЙ/songs/Lizzy bad girl/';

  static const textFileName = 'text.txt';
  static const translationFileName = 'translation.txt';
  static const textTranslationMixedFileName = 'textTranslationMixed.txt';
  static const dictionaryFileName = 'dictionary.txt';
  static const allFileName =
      'all.txt'; //contains text, translation, textTranslationMixed, dictionary
  static const backgroundImageFile = 'transparent1400.png';
  static const maskImageFile = 'mask.png';
  static const imagesFolder = 'images/';

  static const arial44ZipFile =
      'F:/A SONGS CHANNELS/АНГЛИЙСКИЙ С ПЕСНЕЙ/fonts/fnt/arial44/fnt.zip';
  static const openSans48ZipFile =
      'F:/A SONGS CHANNELS/АНГЛИЙСКИЙ С ПЕСНЕЙ/fonts/fnt/openSansBold48/openSansBold48.zip';
  static const openSans44ZipFile =
      'F:/A SONGS CHANNELS/АНГЛИЙСКИЙ С ПЕСНЕЙ/fonts/fnt/openSansBold44/openSansBold44.zip';

  static const aiApiKey = '';

  static const translationPrompt =
      '''
               Translate the song text below from $sourceLanguage \n
               to $targetLanguage. \n
               Translation should be done line by line. \n
               The translation should contains the same ammount \n
               of lines as the original text. \n
               Each line should be translated as literal as possible. \n
               But without losing the whole meaning of the song. \n
               Return result as text. 

                                     ''';

  static const dictionaryEntryPrompt =
      '''
               Create $sourceLanguage to $targetLanguage dictionary \n
               entry for the word specified below. \n
               Format: 
               word [transcription] translation \n
               part of speech
               Usage example 1 : Sentence / Translation \n
               Usage example 2 : Sentence / Translation \n
               In case part of speech is verb \n
               provide second and third form. 
               return result as JSON.
                                        ''';
}

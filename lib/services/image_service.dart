import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:song_translator/config.dart';

final class ImageService {
  ImageService._() {
    init();
  }
  static final _instance = ImageService._();
  factory ImageService() {
    return _instance;
  }

  late img.BitmapFont arial44;
  late img.BitmapFont openSans44;
  late img.BitmapFont openSans48;

  void init() {
    var arial44Bytes = File(SongConfig.arial44ZipFile).readAsBytesSync();
    arial44 = img.BitmapFont.fromZip(arial44Bytes);

    var openSans44Bytes = File(SongConfig.openSans44ZipFile).readAsBytesSync();
    openSans44 = img.BitmapFont.fromZip(openSans44Bytes);

    var openSans48Bytes = File(SongConfig.openSans48ZipFile).readAsBytesSync();
    openSans48 = img.BitmapFont.fromZip(openSans48Bytes);
  }

  void draw(
    String line,
    String translation,
    String pathToBgImage,
    String pathToResultImage,
  ) {
    final bytes = File(pathToBgImage).readAsBytesSync();
    final bg = img.decodeImage(bytes);
    if (bg == null) {
      throw Exception('Cannot decode image: $pathToBgImage');
    }
    print('bg.format=${bg.format}  channels=${bg.numChannels}');

    // img.drawRect(
    //   bg,
    //   x1: 80,
    //   y1: 85,
    //   x2: 1000 - 80,
    //   y2: 355,
    //   radius: 30,
    //   thickness: 0.5,
    //   color: img.ColorUint8.rgba(255, 255, 255, 255),
    // );

    // img.fillRect(
    //   bg,
    //   x1: 80,
    //   y1: 85,
    //   x2: 1000 - 80,
    //   y2: 355,
    //   radius: 30,
    //   color: img.ColorUint8.rgba(255, 255, 255, 50),
    // );

    int lineX = calculateX(line, bg.width, 25);

    img.drawString(
      bg,
      line,
      x: lineX + 4,
      y: 103,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(33, 2, 36, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      line,
      x: lineX,
      y: 100,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(250, 241, 162, 255),
      blend: img.BlendMode.alpha,
    );

    int translationX = calculateX(translation, bg.width, 24.4);

    img.drawString(
      bg,
      translation,
      x: translationX + 4,
      y: 203,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(20, 20, 20, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      translation,
      x: translationX,
      y: 200,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(255, 255, 255, 255),
      blend: img.BlendMode.alpha,
    );

    final outBytes = img.encodePng(bg);
    File(pathToResultImage).writeAsBytesSync(outBytes);
  }

  void drawLines(
    List<String> lines,
    List<String> translations,
    String pathToBgImage,
    String pathToResultImage,
  ) {
    final bytes = File(pathToBgImage).readAsBytesSync();
    final bg = img.decodeImage(bytes);
    if (bg == null) {
      throw Exception('Cannot decode image: $pathToBgImage');
    }
    print('bg.format=${bg.format}  channels=${bg.numChannels}');

    int lineX = calculateX(lines[0], bg.width, 25);

    img.drawString(
      bg,
      lines[0],
      x: lineX + 4,
      y: 103,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(33, 2, 36, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      lines[0],
      x: lineX,
      y: 100,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(250, 241, 162, 255),
      blend: img.BlendMode.alpha,
    );

    int translationX = calculateX(translations[0], bg.width, 24.4);

    img.drawString(
      bg,
      translations[0],
      x: translationX + 4,
      y: 183,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(20, 20, 20, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      translations[0],
      x: translationX,
      y: 180,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(255, 255, 255, 255),
      blend: img.BlendMode.alpha,
    );

    //Draw second line

    lineX = calculateX(lines[1], bg.width, 25);

    img.drawString(
      bg,
      lines[1],
      x: lineX + 4,
      y: 283,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(33, 2, 36, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      lines[1],
      x: lineX,
      y: 280,
      font: openSans48, //img.arial48,
      color: img.ColorUint8.rgba(250, 241, 162, 255),
      blend: img.BlendMode.alpha,
    );

    translationX = calculateX(translations[1], bg.width, 24.4);

    img.drawString(
      bg,
      translations[1],
      x: translationX + 4,
      y: 363,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(20, 20, 20, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      translations[1],
      x: translationX,
      y: 360,
      font: openSans44, //img.arial48,
      color: img.ColorUint8.rgba(255, 255, 255, 255),
      blend: img.BlendMode.alpha,
    );

    final outBytes = img.encodePng(bg);
    File(pathToResultImage).writeAsBytesSync(outBytes);
  }

  int calculateX(String line, int bgWidth, double letterWidth) {
    int x = ((bgWidth - line.length * letterWidth) / 2).round();
    return x;
  }

  void drawSong() {
    drawTitle();
    List<String> lines = File(
      SongConfig.workingDir + SongConfig.textFileName,
    ).readAsLinesSync();

    List<String> translations = File(
      SongConfig.workingDir + SongConfig.translationFileName,
    ).readAsLinesSync();

    String pathToBgImage = SongConfig.workingDir + SongConfig.backgroundImageFile;
    String pathToResultImageTemplate =
        '${SongConfig.workingDir}${SongConfig.imagesFolder}number.png';

    int pageNumber = 2;

    List<String> twoLines = [];
    List<String> twoTranslations = [];

    for (int i = 0; i < lines.length; i++) {
      if (lines[i].trim().isEmpty) {
        continue;
      }
      twoLines.add(lines[i]);
      twoTranslations.add(translations[i]);
      if (twoLines.length == 2) {
        drawLines(
          twoLines,
          twoTranslations,
          pathToBgImage,
          pathToResultImageTemplate.replaceFirst('number', pageNumber.toString()),
        );
        twoLines = [];
        twoTranslations = [];
        pageNumber++;
      }
    }
  }

  void drawTitle() {
    String name = SongConfig.title;
    String translation = SongConfig.translatedTitle;
    String pathToBgImage = SongConfig.workingDir + SongConfig.backgroundImageFile;
    String pathToResultImage = '${SongConfig.workingDir}${SongConfig.imagesFolder}1.png';

    final bytes = File(pathToBgImage).readAsBytesSync();
    final bg = img.decodeImage(bytes);
    if (bg == null) {
      throw Exception('Cannot decode image: $pathToBgImage');
    }
    print('bg.format=${bg.format}  channels=${bg.numChannels}');

    int lineX = calculateX(name, bg.width, 25);

    img.drawString(
      bg,
      name,
      x: lineX + 4,
      y: 203,
      font: openSans48,
      color: img.ColorUint8.rgba(33, 2, 36, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      name,
      x: lineX,
      y: 200,
      font: openSans48,
      color: img.ColorUint8.rgb(189, 248, 183),
      blend: img.BlendMode.alpha,
    );

    int translationX = calculateX(translation, bg.width, 24.4);

    img.drawString(
      bg,
      translation,
      x: translationX + 4,
      y: 303,
      font: openSans44,
      color: img.ColorUint8.rgba(20, 20, 20, 255),
      blend: img.BlendMode.alpha,
    );
    img.drawString(
      bg,
      translation,
      x: translationX,
      y: 300,
      font: openSans44,
      color: img.ColorUint8.rgb(230, 210, 253),
      blend: img.BlendMode.alpha,
    );

    final outBytes = img.encodePng(bg);
    File(pathToResultImage).writeAsBytesSync(outBytes);
  }
}

void main() {
  // String pathToBgImage = SongConfig.workingDir + SongConfig.backgroundImageFile;
  // String pathToResultImage = '${SongConfig.workingDir}${SongConfig.imagesFolder}4.png';
  // print(pathToBgImage);
  // print(pathToResultImage);
  // ImageService().drawLines(
  //   ['Three weeks she says it’s hers to own', 'No calls no whispers on her phone'],
  //   ['Три недели она говорит, что это принадлежит ей', 'Ни звонков, ни шепота в ее телефоне'],
  //   pathToBgImage,
  //   pathToResultImage,
  // );

  ImageService().drawSong();
}

import 'dart:io';
import 'dart:ui';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrService {
  late final TextRecognizer _textRecognizerArabic;
  late final TextRecognizer _textRecognizerLatin;

  OcrService() {
    _textRecognizerArabic = TextRecognizer(script: TextRecognitionScript.latin);
    _textRecognizerLatin = TextRecognizer(script: TextRecognitionScript.latin);
  }

  Future<OcrResult> recognizeText(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);

    // Run both recognizers in parallel
    final results = await Future.wait([
      _textRecognizerLatin.processImage(inputImage),
      _textRecognizerArabic.processImage(inputImage),
    ]);

    final latinResult = results[0];
    final arabicResult = results[1];

    // Merge results, deduplicating by block position
    final allBlocks = <TextBlock>[];
    final seenTexts = <String>{};

    for (final block in latinResult.blocks) {
      final text = block.text.trim();
      if (text.isNotEmpty && !seenTexts.contains(text)) {
        allBlocks.add(block);
        seenTexts.add(text);
      }
    }

    for (final block in arabicResult.blocks) {
      final text = block.text.trim();
      if (text.isNotEmpty && !seenTexts.contains(text)) {
        allBlocks.add(block);
        seenTexts.add(text);
      }
    }

    // Sort blocks by vertical position (top to bottom)
    allBlocks.sort((a, b) =>
        a.boundingBox.top.compareTo(b.boundingBox.top));

    final mergedText = allBlocks.map((b) => b.text).join('\n');

    return OcrResult(
      text: mergedText,
      blocks: allBlocks.map((b) => OcrBlock(
        text: b.text,
        boundingBox: b.boundingBox,
        lines: b.lines.map((l) => OcrLine(
          text: l.text,
          boundingBox: l.boundingBox,
          elements: l.elements.map((e) => OcrElement(
            text: e.text,
            boundingBox: e.boundingBox,
          )).toList(),
        )).toList(),
      )).toList(),
    );
  }

  void dispose() {
    _textRecognizerArabic.close();
    _textRecognizerLatin.close();
  }
}

class OcrResult {
  final String text;
  final List<OcrBlock> blocks;

  OcrResult({required this.text, required this.blocks});

  List<String> get lines => text.split('\n').where((l) => l.trim().isNotEmpty).toList();
}

class OcrBlock {
  final String text;
  final Rect boundingBox;
  final List<OcrLine> lines;

  OcrBlock({
    required this.text,
    required this.boundingBox,
    required this.lines,
  });
}

class OcrLine {
  final String text;
  final Rect boundingBox;
  final List<OcrElement> elements;

  OcrLine({
    required this.text,
    required this.boundingBox,
    required this.elements,
  });
}

class OcrElement {
  final String text;
  final Rect boundingBox;

  OcrElement({required this.text, required this.boundingBox});
}

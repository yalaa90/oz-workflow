import 'dart:io';
import 'package:image/image.dart' as img;

class ImageProcessor {
  Future<File> enhanceImage(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    var image = img.decodeImage(bytes);

    if (image == null) return imageFile;

    image = img.bakeOrientation(image);
    image = img.grayscale(image);
    image = img.contrast(image, contrast: 140);
    image = img.adjustColor(image, brightness: 0.05);
    image = img.normalize(image, min: 0, max: 255);

    final enhancedBytes = img.encodeJpg(image, quality: 95);
    final outputPath = imageFile.path.replaceAll('.jpg', '_enhanced.jpg');
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(enhancedBytes);

    return outputFile;
  }

  Future<File> improveForOcr(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    var image = img.decodeImage(bytes);

    if (image == null) return imageFile;

    image = img.grayscale(image);
    image = img.contrast(image, contrast: 160);
    image = img.normalize(image, min: 0, max: 255);

    for (int y = 0; y < image.height; y++) {
      for (int x = 0; x < image.width; x++) {
        final pixel = image.getPixel(x, y);
        final luminance = img.getLuminance(pixel);
        if (luminance > 128) {
          image.setPixel(x, y, img.ColorRgb8(255, 255, 255));
        } else {
          image.setPixel(x, y, img.ColorRgb8(0, 0, 0));
        }
      }
    }

    final ocrBytes = img.encodeJpg(image, quality: 98);
    final outputPath = imageFile.path.replaceAll('.jpg', '_ocr.jpg');
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(ocrBytes);

    return outputFile;
  }

  Future<File> removeShadows(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    var image = img.decodeImage(bytes);

    if (image == null) return imageFile;

    image = img.grayscale(image);
    image = img.normalize(image, min: 0, max: 255);
    image = img.contrast(image, contrast: 150);

    final outputBytes = img.encodeJpg(image, quality: 95);
    final outputPath = imageFile.path.replaceAll('.jpg', '_noshadow.jpg');
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(outputBytes);

    return outputFile;
  }
}

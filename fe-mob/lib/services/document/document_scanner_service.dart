import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class DocumentScannerService {
  Future<String?> detectDocumentEdges(String imagePath) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final outputPath = p.join(
        tempDir.path,
        'cropped_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      final originalFile = File(imagePath);
      if (await originalFile.exists()) {
        await originalFile.copy(outputPath);
        return outputPath;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<String> getTempImagePath() async {
    final tempDir = await getTemporaryDirectory();
    return p.join(
      tempDir.path,
      'scan_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
  }
}

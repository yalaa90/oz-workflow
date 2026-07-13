import 'dart:io';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';

class BarcodeScannerService {
  late final BarcodeScanner _barcodeScanner;

  BarcodeScannerService() {
    _barcodeScanner = BarcodeScanner(
      formats: [
        BarcodeFormat.qrCode,
        BarcodeFormat.code128,
        BarcodeFormat.code39,
        BarcodeFormat.ean13,
        BarcodeFormat.ean8,
        BarcodeFormat.dataMatrix,
        BarcodeFormat.code93,
      ],
    );
  }

  Future<List<ScannedBarcode>> scanBarcodes(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final barcodes = await _barcodeScanner.processImage(inputImage);

    return barcodes.map((barcode) => ScannedBarcode(
      value: barcode.rawValue ?? '',
      type: barcode.type.name,
      format: barcode.format.name,
    )).toList();
  }

  BarcodeExtraction extractBarcodes(List<ScannedBarcode> barcodes) {
    String? productionOrder;
    String? materialBarcode;
    String? sequenceBarcode;

    for (final barcode in barcodes) {
      final value = barcode.value;

      // Production orders are typically numeric and longer
      if (productionOrder == null && RegExp(r'^\d{6,}$').hasMatch(value)) {
        productionOrder = value;
      }
      // Material barcodes often start with letters
      else if (materialBarcode == null && RegExp(r'^[A-Z]{2,}\d+').hasMatch(value)) {
        materialBarcode = value;
      }
      // Sequence barcodes
      else if (sequenceBarcode == null && value.contains('SEQ')) {
        sequenceBarcode = value;
      }
    }

    // Fallback: assign remaining barcodes
    if (productionOrder == null && barcodes.isNotEmpty) {
      productionOrder = barcodes.first.value;
    }
    if (materialBarcode == null && barcodes.length > 1) {
      materialBarcode = barcodes[1].value;
    }

    return BarcodeExtraction(
      productionOrder: productionOrder,
      materialBarcode: materialBarcode,
      sequenceBarcode: sequenceBarcode,
      allBarcodes: barcodes,
    );
  }

  void dispose() {
    _barcodeScanner.close();
  }
}

class ScannedBarcode {
  final String value;
  final String type;
  final String format;

  ScannedBarcode({
    required this.value,
    required this.type,
    required this.format,
  });
}

class BarcodeExtraction {
  final String? productionOrder;
  final String? materialBarcode;
  final String? sequenceBarcode;
  final List<ScannedBarcode> allBarcodes;

  BarcodeExtraction({
    this.productionOrder,
    this.materialBarcode,
    this.sequenceBarcode,
    required this.allBarcodes,
  });
}

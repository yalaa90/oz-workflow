import 'dart:io';
import '../models/work_order_scan_result.dart';
import 'ocr/ocr_service.dart';
import 'ocr/ocr_parser.dart';
import 'barcode/barcode_scanner_service.dart';
import 'document/image_processor.dart';

class WorkOrderParser {
  final OcrService _ocrService;
  final BarcodeScannerService _barcodeScannerService;
  final ImageProcessor _imageProcessor;

  WorkOrderParser({
    OcrService? ocrService,
    BarcodeScannerService? barcodeScannerService,
    ImageProcessor? imageProcessor,
  })  : _ocrService = ocrService ?? OcrService(),
        _barcodeScannerService =
            barcodeScannerService ?? BarcodeScannerService(),
        _imageProcessor = imageProcessor ?? ImageProcessor();

  Future<WorkOrderScanResult> processImage(File imageFile) async {
    // Step 1: Enhance image for better OCR
    final enhancedImage = await _imageProcessor.enhanceImage(imageFile);
    final ocrImage = await _imageProcessor.improveForOcr(enhancedImage);

    // Step 2: Scan barcodes
    final barcodes = await _barcodeScannerService.scanBarcodes(imageFile);
    final barcodeExtraction =
        _barcodeScannerService.extractBarcodes(barcodes);

    // Step 3: Run OCR on enhanced image
    final ocrResult = await _ocrService.recognizeText(ocrImage);

    // Step 4: Parse OCR text
    final parsed = OcrParser.parse(ocrResult.text);

    // Step 5: Merge barcode data with OCR results
    final productionOrder =
        barcodeExtraction.productionOrder ?? parsed.productionOrder;
    final materialBarcode = barcodeExtraction.materialBarcode;

    // Step 6: Build result with confidence scores
    return WorkOrderScanResult(
      productionOrder: productionOrder,
      productionOrderConfidence: productionOrder != null ? 0.95 : 0.0,
      materialNumber: parsed.materialNumber,
      materialNumberConfidence: _calculateConfidence(
        parsed.materialNumber,
        minLength: 3,
      ),
      materialDescription: parsed.materialDescription,
      materialDescriptionConfidence: _calculateConfidence(
        parsed.materialDescription,
        minLength: 5,
      ),
      quantity: parsed.quantity,
      quantityConfidence: parsed.quantity != null ? 0.90 : 0.0,
      sequenceNumber: parsed.sequenceNumber,
      sequenceNumberConfidence: _calculateConfidence(
        parsed.sequenceNumber,
        minLength: 1,
      ),
      startDate: parsed.startDate,
      startDateConfidence: parsed.startDate != null ? 0.85 : 0.0,
      endDate: parsed.endDate,
      endDateConfidence: parsed.endDate != null ? 0.85 : 0.0,
      size1: parsed.size1,
      size1Confidence: parsed.size1 != null ? 0.80 : 0.0,
      size2: parsed.size2,
      size2Confidence: parsed.size2 != null ? 0.80 : 0.0,
      bom: parsed.bom,
      routing: parsed.routing,
      rawText: ocrResult.text,
      materialBarcode: materialBarcode,
      sequenceBarcode: barcodeExtraction.sequenceBarcode,
    );
  }

  double _calculateConfidence(String? value, {int minLength = 1}) {
    if (value == null || value.trim().isEmpty) return 0.0;
    if (value.length >= minLength + 5) return 0.95;
    if (value.length >= minLength + 3) return 0.88;
    if (value.length >= minLength) return 0.80;
    return 0.60;
  }

  void dispose() {
    _ocrService.dispose();
    _barcodeScannerService.dispose();
  }
}

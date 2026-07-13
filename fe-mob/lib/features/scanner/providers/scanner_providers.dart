import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import '../../../models/work_order_scan_result.dart';
import '../../../services/document/document_scanner_service.dart';
import '../../../services/document/image_processor.dart';
import '../../../services/work_order_parser.dart';

class ScannerState {
  final File? processedImage;
  final WorkOrderScanResult? scanResult;
  final bool isProcessing;
  final String? error;
  final String? processingStep;

  const ScannerState({
    this.processedImage,
    this.scanResult,
    this.isProcessing = false,
    this.error,
    this.processingStep,
  });

  ScannerState copyWith({
    File? processedImage,
    WorkOrderScanResult? scanResult,
    bool? isProcessing,
    String? error,
    String? processingStep,
  }) {
    return ScannerState(
      processedImage: processedImage ?? this.processedImage,
      scanResult: scanResult ?? this.scanResult,
      isProcessing: isProcessing ?? this.isProcessing,
      error: error,
      processingStep: processingStep ?? this.processingStep,
    );
  }
}

class ScannerNotifier extends StateNotifier<ScannerState> {
  final WorkOrderParser _parser;
  final ImageProcessor _imageProcessor;
  final DocumentScannerService _documentScanner;

  ScannerNotifier()
      : _parser = WorkOrderParser(),
        _imageProcessor = ImageProcessor(),
        _documentScanner = DocumentScannerService(),
        super(const ScannerState());

  Future<void> processImage(File imageFile) async {
    state = state.copyWith(
      isProcessing: true,
      error: null,
      processingStep: 'Detecting edges...',
    );

    try {
      // Step 1: Detect document edges
      state = state.copyWith(processingStep: 'Detecting document edges...');
      final croppedPath =
          await _documentScanner.detectDocumentEdges(imageFile.path);

      final fileToProcess =
          croppedPath != null ? File(croppedPath) : imageFile;

      // Step 2: Enhance image
      state = state.copyWith(processingStep: 'Enhancing image...');
      final enhanced = await _imageProcessor.enhanceImage(fileToProcess);

      state = state.copyWith(processedImage: enhanced);

      // Step 3: Parse (includes OCR + barcode)
      state = state.copyWith(processingStep: 'Running OCR...');
      final result = await _parser.processImage(enhanced);

      state = state.copyWith(
        isProcessing: false,
        scanResult: result,
        processingStep: null,
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        error: 'Failed to process document: ${e.toString()}',
        processingStep: null,
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void reset() {
    state = const ScannerState();
  }
}

final scannerProvider =
    StateNotifierProvider<ScannerNotifier, ScannerState>((ref) {
  return ScannerNotifier();
});

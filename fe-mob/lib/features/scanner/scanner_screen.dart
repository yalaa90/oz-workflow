import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/constants/color_constants.dart';
import '../../core/utils/snackbar_helper.dart';
import 'providers/scanner_providers.dart';
import 'dart:io';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Camera permission is required',
          type: SnackBarType.error,
        );
      }
      return;
    }

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          SnackbarHelper.show(
            context,
            message: 'No cameras found',
            type: SnackBarType.error,
          );
        }
        return;
      }

      _cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await _cameraController!.initialize();
      if (mounted) {
        setState(() => _isCameraInitialized = true);
      }
    } catch (e) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Failed to initialize camera: $e',
          type: SnackBarType.error,
        );
      }
    }
  }

  Future<void> _captureImage() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final file = await _cameraController!.takePicture();
      if (mounted) {
        _processImage(File(file.path));
      }
    } catch (e) {
      setState(() => _isProcessing = false);
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Failed to capture image',
          type: SnackBarType.error,
        );
      }
    }
  }

  Future<void> _pickFromGallery() async {
    final status = await Permission.photos.request();
    if (!status.isGranted) {
      final storageStatus = await Permission.storage.request();
      if (!storageStatus.isGranted) {
        if (mounted) {
          SnackbarHelper.show(
            context,
            message: 'Gallery permission is required',
            type: SnackBarType.error,
          );
        }
        return;
      }
    }

    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null && mounted) {
        setState(() => _isProcessing = true);
        _processImage(File(image.path));
      }
    } catch (e) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Failed to pick image',
          type: SnackBarType.error,
        );
      }
    }
  }

  Future<void> _processImage(File imageFile) async {
    try {
      final scannerState = ref.read(scannerProvider.notifier);
      await scannerState.processImage(imageFile);

      if (mounted) {
        final result = ref.read(scannerProvider);
        if (result.scanResult != null) {
          context.push('/scanner/review', extra: result.scanResult);
        } else if (result.error != null) {
          SnackbarHelper.show(
            context,
            message: result.error!,
            type: SnackBarType.error,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Processing failed: $e',
          type: SnackBarType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Scan Work Order'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          if (_isCameraInitialized && _cameraController != null)
            Center(
              child: CameraPreview(_cameraController!),
            )
          else
            const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),

          if (_isCameraInitialized)
            CustomPaint(
              painter: _DocumentOverlayPainter(),
              size: Size.infinite,
            ),

          if (_isProcessing)
            Container(
              color: Colors.black54,
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: AppColors.primary),
                    SizedBox(height: 16),
                    Text(
                      'Processing document...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          if (!_isProcessing)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _CircleButton(
                      icon: Icons.photo_library_outlined,
                      label: 'Gallery',
                      onTap: _pickFromGallery,
                    ),
                    GestureDetector(
                      onTap: _captureImage,
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white, width: 4),
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    _CircleButton(
                      icon: Icons.flash_auto,
                      label: 'Flash',
                      onTap: () async {
                        if (_cameraController != null) {
                          final flashMode =
                              _cameraController!.value.flashMode ==
                                      FlashMode.auto
                                  ? FlashMode.torch
                                  : FlashMode.auto;
                          await _cameraController!
                              .setFlashMode(flashMode);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),

          if (!_isProcessing)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline,
                        color: Colors.white70, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Align the work order paper within the frame',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CircleButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.15),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final margin = size.width * 0.1;
    final top = size.height * 0.15;
    final rect = Rect.fromLTWH(margin, top, size.width - margin * 2,
        size.height * 0.6);

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(12)),
      paint,
    );

    final cornerPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final cornerLength = 20.0;
    final corners = [
      rect.topLeft,
      rect.topRight,
      rect.bottomLeft,
      rect.bottomRight,
    ];

    for (final corner in corners) {
      final isTop = corner.dy == rect.top;
      final isLeft = corner.dx == rect.left;

      canvas.drawLine(
        corner,
        Offset(
          corner.dx + (isLeft ? cornerLength : -cornerLength),
          corner.dy,
        ),
        cornerPaint,
      );
      canvas.drawLine(
        corner,
        Offset(
          corner.dx,
          corner.dy + (isTop ? cornerLength : -cornerLength),
        ),
        cornerPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

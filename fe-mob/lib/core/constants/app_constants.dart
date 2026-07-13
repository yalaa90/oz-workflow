abstract class AppConstants {
  static const String appName = 'OZ-Flow MES';
  static const String appVersion = '1.0.0';
  static const int defaultPageSize = 20;
  static const int maxRetryAttempts = 3;
  static const Duration requestTimeout = Duration(seconds: 30);
  static const Duration cacheTimeout = Duration(minutes: 5);
  static const double minTouchTarget = 48.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double cardBorderRadius = 12.0;
  static const double buttonBorderRadius = 8.0;

  // OCR Confidence Threshold
  static const double ocrConfidenceThreshold = 0.80;
}

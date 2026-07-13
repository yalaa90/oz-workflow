class EnvConfig {
  final String baseUrl;
  final String appName;
  final bool enableLogging;

  const EnvConfig({
    required this.baseUrl,
    required this.appName,
    this.enableLogging = false,
  });

  static const dev = EnvConfig(
    baseUrl: 'http://10.0.2.2:8080/api/v1',
    appName: 'OZ-Flow MES (Dev)',
    enableLogging: true,
  );

  static const staging = EnvConfig(
    baseUrl: 'https://staging-api.ozflow.com/api/v1',
    appName: 'OZ-Flow MES (Staging)',
    enableLogging: true,
  );

  static const prod = EnvConfig(
    baseUrl: 'https://api.ozflow.com/api/v1',
    appName: 'OZ-Flow MES',
    enableLogging: false,
  );

  static EnvConfig get current => _instance ?? dev;
  static EnvConfig? _instance;

  static void init(EnvConfig config) {
    _instance = config;
  }

  String get authBaseUrl => baseUrl.replaceAll('/api/v1', '');
}

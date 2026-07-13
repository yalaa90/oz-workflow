import 'env_config.dart';

class AppConfig {
  static EnvConfig get env => EnvConfig.current;

  static bool get isDev => env == EnvConfig.dev;

  static bool get isProd => env == EnvConfig.prod;

  static String get baseUrl => env.baseUrl;

  static String get authBaseUrl => env.authBaseUrl;

  static bool get enableLogging => env.enableLogging;
}

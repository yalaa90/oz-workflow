import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';

class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo(this._connectivity);

  Future<bool> get isConnected async {
    final connectivityResults = await _connectivity.checkConnectivity();
    if (connectivityResults.isEmpty || connectivityResults.contains(ConnectivityResult.none)) return false;

    try {
      final result = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}

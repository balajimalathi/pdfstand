import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'connectivity.dart';

/// Created by Balaji Malathi on 4/24/2025 at 10:06.

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();

  factory ConnectivityService() => _instance;

  ConnectivityService._internal() {
    _connectivity.onConnectivityChanged.listen(_updateStatus);
  }

  final Connectivity _connectivity = Connectivity();
  final StreamController<NetworkStatus> _controller =
      StreamController<NetworkStatus>.broadcast();

  Stream<NetworkStatus> get statusStream => _controller.stream;

  void _updateStatus(List<ConnectivityResult> results) {
    ConnectivityResult result;
    result = results.isNotEmpty ? results.first : ConnectivityResult.none;

    switch (result) {
      case ConnectivityResult.mobile:
        _controller.add(NetworkStatus.mobile);
        break;
      case ConnectivityResult.wifi:
        _controller.add(NetworkStatus.wifi);
        break;
      default:
        _controller.add(NetworkStatus.offline);
    }
  }

  Future<NetworkStatus> getCurrentStatus() async {
    final results = await _connectivity.checkConnectivity();

    var result = results.isNotEmpty ? results.first : ConnectivityResult.none;

    switch (result) {
      case ConnectivityResult.mobile:
        return NetworkStatus.mobile;
      case ConnectivityResult.wifi:
        return NetworkStatus.wifi;
      case ConnectivityResult.none:
        return NetworkStatus.offline;
      default:
        return NetworkStatus.offline;
    }
  }

  void dispose() {
    _controller.close();
  }
}

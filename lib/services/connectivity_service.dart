import 'dart:async';

// A mock connectivity service for architecture demonstration
class ConnectivityService {
  bool _isConnected = true; // Assume online by default
  final _controller = StreamController<bool>.broadcast();

  bool get isConnected => _isConnected;
  Stream<bool> get onConnectivityChanged => _controller.stream;

  void setMockConnection(bool online) {
    _isConnected = online;
    _controller.add(online);
  }

  void dispose() {
    _controller.close();
  }
}

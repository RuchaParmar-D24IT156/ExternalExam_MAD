import 'dart:async';
import 'connectivity_service.dart';

class SyncService {
  final ConnectivityService _connectivityService;
  final List<String> _pendingSyncQueue = [];

  SyncService(this._connectivityService) {
    _connectivityService.onConnectivityChanged.listen((isOnline) {
      if (isOnline && _pendingSyncQueue.isNotEmpty) {
        _syncPendingItems();
      }
    });
  }

  void queueUpdate(String actionDescription) {
    if (_connectivityService.isConnected) {
      _syncToServer(actionDescription);
    } else {
      _pendingSyncQueue.add(actionDescription);
      print('Added to sync queue: $actionDescription');
    }
  }

  Future<void> _syncPendingItems() async {
    print('Internet restored. Syncing ${_pendingSyncQueue.length} items...');
    for (var item in List.from(_pendingSyncQueue)) {
      await _syncToServer(item);
      _pendingSyncQueue.remove(item);
    }
    print('Sync complete.');
  }

  Future<void> _syncToServer(String actionDescription) async {
    // Simulate API call to Firebase or backend
    await Future.delayed(const Duration(milliseconds: 500));
    print('Synced to server: $actionDescription');
  }
}

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/stock_log_model.dart';
import '../repositories/inventory_repository.dart';

class LogsProvider extends ChangeNotifier {
  final InventoryRepository _repository;
  final Uuid _uuid = const Uuid();

  List<StockLogModel> _logs = [];

  LogsProvider(this._repository) {
    loadLogs();
  }

  List<StockLogModel> get logs => _logs;

  void loadLogs() {
    _logs = _repository.getAllLogs();
    notifyListeners();
  }

  Future<void> recordLog({
    required String type,
    required String description,
    required int quantityChange,
    required String user,
  }) async {
    final log = StockLogModel(
      id: _uuid.v4(),
      type: type,
      description: description,
      timestamp: DateTime.now(),
      quantityChange: quantityChange,
      user: user,
    );
    await _repository.addLog(log);
    loadLogs();
  }
}

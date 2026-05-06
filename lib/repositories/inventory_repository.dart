import '../models/product_model.dart';
import '../models/stock_log_model.dart';
import '../models/analytics_model.dart';
import '../services/database_service.dart';
import '../services/sync_service.dart';

class InventoryRepository {
  final DatabaseService _dbService;
  final SyncService _syncService;

  InventoryRepository(this._dbService, this._syncService);

  // Products
  List<ProductModel> getAllProducts() {
    try {
      return _dbService.productBox.values.toList();
    } catch (e) {
      print('DB Error getting products: $e');
      return [];
    }
  }

  Future<void> addProduct(ProductModel product) async {
    try {
      await _dbService.productBox.put(product.id, product);
      _syncService.queueUpdate('Added product ${product.sku}');
    } catch (e) {
      print('DB Error adding product: $e');
      rethrow;
    }
  }

  Future<void> updateProduct(ProductModel product) async {
    try {
      await product.save();
      _syncService.queueUpdate('Updated product ${product.sku}');
    } catch (e) {
      print('DB Error updating product: $e');
      rethrow;
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await _dbService.productBox.delete(id);
      _syncService.queueUpdate('Deleted product $id');
    } catch (e) {
      print('DB Error deleting product: $e');
      rethrow;
    }
  }

  // Logs
  List<StockLogModel> getAllLogs() {
    try {
      final logs = _dbService.logsBox.values.toList();
      logs.sort((a, b) => b.timestamp.compareTo(a.timestamp)); // Newest first
      return logs;
    } catch (e) {
      print('DB Error getting logs: $e');
      return [];
    }
  }

  Future<void> addLog(StockLogModel log) async {
    try {
      await _dbService.logsBox.put(log.id, log);
      _syncService.queueUpdate('Added log ${log.type}');
    } catch (e) {
      print('DB Error adding log: $e');
      rethrow;
    }
  }

  // Analytics
  AnalyticsModel getAnalytics() {
    final products = getAllProducts();
    final logs = getAllLogs();
    
    int totalStock = 0;
    int lowStockCount = 0;
    int restockNeeded = 0;

    for (var p in products) {
      totalStock += p.quantity;
      if (p.quantity <= p.threshold) lowStockCount++;
      restockNeeded += p.suggestedRestock;
    }

    // Mock turnover rate and stock movement based on logs
    double turnoverRate = 8.4;
    int stockMovement = logs.length * 15; // Just a mock metric

    return AnalyticsModel(
      turnoverRate: turnoverRate,
      lowStockCount: lowStockCount,
      totalStock: totalStock,
      restockNeeded: restockNeeded,
      stockMovement: stockMovement,
    );
  }
}

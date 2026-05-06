import 'package:hive_flutter/hive_flutter.dart';
import '../models/product_model.dart';
import '../models/stock_log_model.dart';
import '../models/stock_status.dart';
import '../core/constants/app_constants.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  late Box<ProductModel> _productBox;
  late Box<StockLogModel> _logsBox;

  Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    Hive.registerAdapter(StockStatusAdapter());
    Hive.registerAdapter(ProductModelAdapter());
    Hive.registerAdapter(StockLogModelAdapter());

    // Open Boxes
    _productBox = await Hive.openBox<ProductModel>(AppConstants.productBox);
    _logsBox = await Hive.openBox<StockLogModel>(AppConstants.logsBox);

    // Seed mock data if empty
    if (_productBox.isEmpty) {
      await _seedMockData();
    }
  }

  Box<ProductModel> get productBox => _productBox;
  Box<StockLogModel> get logsBox => _logsBox;

  Future<void> _seedMockData() async {
    final mockProducts = [
      ProductModel(id: '1', name: 'MacBook Pro M3 14', sku: 'LAP-M3-14-512S', category: 'Electronics', quantity: 24, threshold: 5),
      ProductModel(id: '2', name: 'Mechanical Keyboard K2', sku: 'KEY-MECH-K2-RGB', category: 'Peripherals', quantity: 2, threshold: 10),
      ProductModel(id: '3', name: 'UltraWide Monitor 34', sku: 'MON-UW-34-4K', category: 'Office Gear', quantity: 8, threshold: 12),
      ProductModel(id: '4', name: 'Precision Mouse Pro', sku: 'MSE-PRO-WRL-G', category: 'Peripherals', quantity: 56, threshold: 15),
      ProductModel(id: '5', name: 'Noise Cancelling Studio', sku: 'AUD-NCS-V3-BLK', category: 'Accessories', quantity: 32, threshold: 8),
      ProductModel(id: '6', name: 'Thunderbolt 4 Dock', sku: 'DOCK-TB4-UNIV', category: 'Office Gear', quantity: 1, threshold: 6),
      ProductModel(id: '7', name: 'USB-C Cable 2M', sku: 'CBL-USBC-2M', category: 'Cables', quantity: 0, threshold: 20),
    ];

    for (var product in mockProducts) {
      await _productBox.put(product.id, product);
    }
    
    final mockLogs = [
      StockLogModel(id: 'log1', type: 'STOCK IN', description: 'Initial Inventory Setup', timestamp: DateTime.now().subtract(const Duration(days: 2)), quantityChange: 123, user: 'System Admin'),
      StockLogModel(id: 'log2', type: 'STOCK OUT', description: 'Order Fulfillment #ORD-1', timestamp: DateTime.now().subtract(const Duration(hours: 5)), quantityChange: -2, user: 'Sarah Jenkins'),
    ];
    
    for (var log in mockLogs) {
      await _logsBox.put(log.id, log);
    }
  }
}

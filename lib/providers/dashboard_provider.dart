import 'package:flutter/foundation.dart';
import '../models/analytics_model.dart';
import '../models/product_model.dart';
import '../repositories/inventory_repository.dart';

class DashboardProvider extends ChangeNotifier {
  final InventoryRepository _repository;

  AnalyticsModel? _analytics;
  List<ProductModel> _restockSuggestions = [];

  DashboardProvider(this._repository) {
    refreshDashboard();
  }

  AnalyticsModel? get analytics => _analytics;
  List<ProductModel> get restockSuggestions => _restockSuggestions;

  void refreshDashboard() {
    _analytics = _repository.getAnalytics();
    
    // Get products that need restock
    final products = _repository.getAllProducts();
    _restockSuggestions = products.where((p) => p.suggestedRestock > 0).toList();
    // Sort by most critical
    _restockSuggestions.sort((a, b) => b.suggestedRestock.compareTo(a.suggestedRestock));
    
    notifyListeners();
  }
}

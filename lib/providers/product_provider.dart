import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/stock_status.dart';
import '../repositories/inventory_repository.dart';
import '../core/utils/debouncer.dart';

class ProductProvider extends ChangeNotifier {
  final InventoryRepository _repository;
  final Debouncer _debouncer = Debouncer(milliseconds: 300);

  List<ProductModel> _allProducts = [];
  List<ProductModel> _filteredProducts = [];
  
  String _searchQuery = '';
  String _statusFilter = 'Healthy'; // matches default in UI

  ProductProvider(this._repository) {
    loadProducts();
  }

  List<ProductModel> get products => _filteredProducts;
  bool get hasResults => _filteredProducts.isNotEmpty;

  void loadProducts() {
    _allProducts = _repository.getAllProducts();
    _applyFilters();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _debouncer.run(() => _applyFilters());
  }

  void setStatusFilter(String status) {
    _statusFilter = status;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredProducts = _allProducts.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                            p.sku.toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesStatus = _statusFilter == 'All' || p.status.label == _statusFilter;
      
      return matchesSearch && matchesStatus;
    }).toList();
    notifyListeners();
  }

  Future<void> addProduct(ProductModel product) async {
    await _repository.addProduct(product);
    loadProducts();
  }

  Future<void> updateProduct(ProductModel product) async {
    await _repository.updateProduct(product);
    loadProducts();
  }

  Future<void> deleteProduct(String id) async {
    await _repository.deleteProduct(id);
    loadProducts();
  }
}

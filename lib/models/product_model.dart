import 'package:hive/hive.dart';
import 'stock_status.dart';

part 'product_model.g.dart';

@HiveType(typeId: 1)
class ProductModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String sku;

  @HiveField(3)
  String category;

  @HiveField(4)
  int quantity;

  @HiveField(5)
  int threshold;

  ProductModel({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.quantity,
    required this.threshold,
  });

  StockStatus get status {
    if (quantity == 0) return StockStatus.outOfStock;
    if (quantity <= threshold / 2) return StockStatus.critical;
    if (quantity <= threshold) return StockStatus.low;
    return StockStatus.healthy;
  }

  int get suggestedRestock {
    if (status == StockStatus.healthy) return 0;
    return (threshold * 2) - quantity;
  }
}

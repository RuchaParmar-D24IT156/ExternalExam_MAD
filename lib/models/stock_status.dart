import 'package:hive/hive.dart';

part 'stock_status.g.dart';

@HiveType(typeId: 0)
enum StockStatus {
  @HiveField(0)
  healthy,
  @HiveField(1)
  low,
  @HiveField(2)
  critical,
  @HiveField(3)
  outOfStock
}

extension StockStatusExtension on StockStatus {
  String get label {
    switch (this) {
      case StockStatus.healthy:
        return 'Healthy';
      case StockStatus.low:
        return 'Low';
      case StockStatus.critical:
        return 'Critical';
      case StockStatus.outOfStock:
        return 'Out of Stock';
    }
  }
}

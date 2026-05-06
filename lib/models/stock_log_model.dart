import 'package:hive/hive.dart';

part 'stock_log_model.g.dart';

@HiveType(typeId: 2)
class StockLogModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String type; // STOCK IN, STOCK OUT, ADJUSTMENT, CRITICAL

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime timestamp;

  @HiveField(4)
  final int quantityChange;

  @HiveField(5)
  final String user;

  StockLogModel({
    required this.id,
    required this.type,
    required this.description,
    required this.timestamp,
    required this.quantityChange,
    required this.user,
  });
}

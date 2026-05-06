class AnalyticsModel {
  final double turnoverRate;
  final int lowStockCount;
  final int totalStock;
  final int restockNeeded;
  final int stockMovement;

  AnalyticsModel({
    required this.turnoverRate,
    required this.lowStockCount,
    required this.totalStock,
    required this.restockNeeded,
    required this.stockMovement,
  });
}

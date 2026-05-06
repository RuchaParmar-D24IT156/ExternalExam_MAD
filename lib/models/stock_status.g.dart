// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_status.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StockStatusAdapter extends TypeAdapter<StockStatus> {
  @override
  final int typeId = 0;

  @override
  StockStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return StockStatus.healthy;
      case 1:
        return StockStatus.low;
      case 2:
        return StockStatus.critical;
      case 3:
        return StockStatus.outOfStock;
      default:
        return StockStatus.healthy;
    }
  }

  @override
  void write(BinaryWriter writer, StockStatus obj) {
    switch (obj) {
      case StockStatus.healthy:
        writer.writeByte(0);
        break;
      case StockStatus.low:
        writer.writeByte(1);
        break;
      case StockStatus.critical:
        writer.writeByte(2);
        break;
      case StockStatus.outOfStock:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

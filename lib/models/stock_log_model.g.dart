// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_log_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StockLogModelAdapter extends TypeAdapter<StockLogModel> {
  @override
  final int typeId = 2;

  @override
  StockLogModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StockLogModel(
      id: fields[0] as String,
      type: fields[1] as String,
      description: fields[2] as String,
      timestamp: fields[3] as DateTime,
      quantityChange: fields[4] as int,
      user: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, StockLogModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.type)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.timestamp)
      ..writeByte(4)
      ..write(obj.quantityChange)
      ..writeByte(5)
      ..write(obj.user);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockLogModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

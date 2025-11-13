// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wellat_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WellatModelAdapter extends TypeAdapter<WellatModel> {
  @override
  final int typeId = 0;

  @override
  WellatModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WellatModel(
      amount: fields[0] as int,
      name: fields[1] as String,
      date: fields[2] as DateTime,
      category: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, WellatModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.amount)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WellatModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

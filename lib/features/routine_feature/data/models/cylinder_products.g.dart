// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cylinder_products.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CylinderProductsAdapter extends TypeAdapter<CylinderProducts> {
  @override
  final int typeId = 11;

  @override
  CylinderProducts read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CylinderProducts(
      product: fields[1] as String,
      quantity: fields[2] as String,
      category: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CylinderProducts obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.product)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CylinderProductsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_details.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OtpDetailsAdapter extends TypeAdapter<OtpDetails> {
  @override
  final int typeId = 10;

  @override
  OtpDetails read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OtpDetails(
      message: fields[0] as String?,
      otp: fields[1] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, OtpDetails obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.message)
      ..writeByte(1)
      ..write(obj.otp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OtpDetailsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_amiibo.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteAmiiboAdapter extends TypeAdapter<FavoriteAmiibo> {
  @override
  final int typeId = 0;

  @override
  FavoriteAmiibo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteAmiibo(
      head: fields[0] as String,
      name: fields[1] as String,
      image: fields[2] as String,
      gameSeries: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteAmiibo obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.head)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.gameSeries);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteAmiiboAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

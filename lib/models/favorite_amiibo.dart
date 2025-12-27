import 'package:hive/hive.dart';

part 'favorite_amiibo.g.dart';

@HiveType(typeId: 0)
class FavoriteAmiibo extends HiveObject {
  @HiveField(0)
  String head;

  @HiveField(1)
  String name;

  @HiveField(2)
  String image;

  @HiveField(3)
  String gameSeries;

  FavoriteAmiibo({
    required this.head,
    required this.name,
    required this.image,
    required this.gameSeries,
  });
}

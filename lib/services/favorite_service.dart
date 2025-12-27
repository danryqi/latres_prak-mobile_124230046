import 'package:hive/hive.dart';
import 'package:latres_124230046/models/favorite_amiibo.dart';

class FavoriteService {
  static const _boxName = 'favorites';

  Box<FavoriteAmiibo> get _box => Hive.box<FavoriteAmiibo>(_boxName);

  List<FavoriteAmiibo> getAll() {
    return _box.values.toList();
  }

  Future<void> add(FavoriteAmiibo item) async {
    await _box.put(item.head, item);
  }

  Future<void> remove(String head) async {
    await _box.delete(head);
  }

  bool exists(String head) {
    return _box.containsKey(head);
  }
}

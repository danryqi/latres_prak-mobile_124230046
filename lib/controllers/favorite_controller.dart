import 'package:get/get.dart';
import 'package:latres_124230046/models/favorite_amiibo.dart';
import 'package:latres_124230046/services/favorite_service.dart';

class FavoriteController extends GetxController {
  final FavoriteService _service = FavoriteService();

  var favorites = <FavoriteAmiibo>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void load() {
    favorites.assignAll(_service.getAll());
  }

  bool isFavorite(String head) {
    return _service.exists(head);
  }

  Future<void> addFavorite(FavoriteAmiibo item) async {
    await _service.add(item);
    load();
  }

  Future<void> removeFavorite(String head) async {
    await _service.remove(head);
    load();
  }

  Future<void> toggleFavorite({
    required String head,
    required String name,
    required String image,
    required String gameSeries,
  }) async {
    if (isFavorite(head)) {
      await removeFavorite(head);
    } else {
      await addFavorite(
        FavoriteAmiibo(
          head: head,
          name: name,
          image: image,
          gameSeries: gameSeries,
        ),
      );
    }
  }
}

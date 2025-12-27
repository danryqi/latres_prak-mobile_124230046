import 'package:get/get.dart';
import 'package:latres_124230046/services/amiibo_api.dart';

class AmiiboController extends GetxController {
  final AmiiboApiService _api = AmiiboApiService();

  var amiibos = <dynamic>[].obs;
  var loading = false.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAll();
  }

  Future<void> fetchAll() async {
    try {
      loading.value = true;
      error.value = '';
      final data = await _api.fetchAll();
      amiibos.assignAll(data);
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  Future<Map<String, dynamic>> fetchDetailByHead(String head) async {
    return await _api.fetchByHead(head);
  }

  List<String> uniqueCategories() {
    final set = <String>{};
    for (var a in amiibos) {
      if (a['gameSeries'] != null) {
        set.add(a['gameSeries'] as String);
      }
    }
    return set.toList();
  }

  List<dynamic> filterByGameSeries(String series) {
    return amiibos.where((e) => e['gameSeries'] == series).toList();
  }
}

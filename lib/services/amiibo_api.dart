import 'dart:convert';
import 'package:http/http.dart' as http;

class AmiiboApiService {
  static const base = 'https://www.amiiboapi.com/api/amiibo/';

  Future<List<dynamic>> fetchAll() async {
    final url = Uri.parse(base);
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      return (data['amiibo'] as List).map((e) => e).toList();
    } else {
      throw Exception('Failed to fetch amiibo');
    }
  }

  Future<Map<String, dynamic>> fetchByHead(String head) async {
    final url = Uri.parse('$base?head=$head');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final list = data['amiibo'] as List;
      if (list.isNotEmpty) {
        return list.first as Map<String, dynamic>;
      }
      throw Exception('Not found');
    } else {
      throw Exception('Failed to fetch detail');
    }
  }
}

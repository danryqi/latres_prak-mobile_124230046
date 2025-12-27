import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latres_124230046/controllers/amiibo_controller.dart';
import 'package:latres_124230046/controllers/favorite_controller.dart';

class AmiiboDetailView extends StatelessWidget {
  const AmiiboDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final head = Get.arguments as String?;
    final amc = Get.find<AmiiboController>();
    final fav = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Amiibo'),
        centerTitle: true,
        actions: [
          Obx(() {
            if (head == null) return const SizedBox.shrink();
            final isFav = fav.isFavorite(head);
            return IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : null,
              ),
              onPressed: () async {
                final item = amc.amiibos.firstWhere(
                  (e) => e['head'] == head,
                  orElse: () => null,
                );
                if (item == null) {
                  Get.snackbar('Error', 'Data not available');
                  return;
                }
                await fav.toggleFavorite(
                  head: head,
                  name: item['name'] ?? '',
                  image: item['image'] ?? '',
                  gameSeries: item['gameSeries'] ?? '',
                );
                Get.snackbar(
                  'Favorite',
                  fav.isFavorite(head)
                      ? 'Added to favorites'
                      : 'Removed from favorites',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            );
          }),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: head == null ? Future.value({}) : amc.fetchDetailByHead(head),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }

          final data = snap.data ?? {};
          if (data.isEmpty) {
            return const Center(child: Text('No data'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    data['image'] ?? '',
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 280,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image, size: 48),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  data['name'] ?? '',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _infoRow('Game Series', data['gameSeries']),
                _infoRow('Amiibo Series', data['amiiboSeries']),
                _infoRow('Character', data['character']),
                _infoRow('Type', data['type']),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                const Text(
                  'Release',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                if (data['release'] != null && data['release'] is Map)
                  ...((data['release'] as Map).entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text('${e.key}: ${e.value}'),
                    ),
                  ))
                else
                  const Text('-'),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(value?.toString() ?? '-'),
          ),
        ],
      ),
    );
  }
}

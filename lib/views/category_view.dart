import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latres_124230046/controllers/amiibo_controller.dart';
import 'package:latres_124230046/controllers/favorite_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final amc = Get.find<AmiiboController>();
    final fav = Get.find<FavoriteController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          'Nintendo Amiibo',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => Get.toNamed('/favorites'),
          ),
        ],
      ),
      body: Obx(() {
        if (amc.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (amc.error.isNotEmpty) {
          return Center(child: Text('Error: ${amc.error}'));
        }

        final items = amc.amiibos;

        return RefreshIndicator(
          onRefresh: () => amc.fetchAll(),
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.73,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              final head = item['head'] ?? '';
              final name = item['name'] ?? '';
              final gameSeries = item['gameSeries'] ?? '';
              final image = item['image'] ?? '';

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Get.toNamed('/detail', arguments: head),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 7,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            image,
                            fit: BoxFit.cover,
                            loadingBuilder: (c, child, progress) {
                              if (progress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(strokeWidth: 2),
                              );
                            },
                            errorBuilder: (_, __, ___) {
                              return Container(
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.broken_image,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                gameSeries,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Spacer(),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Obx(() {
                                  final isFav = fav.isFavorite(head);
                                  return IconButton(
                                    icon: Icon(
                                      isFav
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFav
                                          ? Colors.red.shade600
                                          : Colors.grey.shade600,
                                    ),
                                    onPressed: () async {
                                      await fav.toggleFavorite(
                                        head: head,
                                        name: name,
                                        image: image,
                                        gameSeries: gameSeries,
                                      );
                                      Get.snackbar(
                                        'Favorite',
                                        isFav
                                            ? 'Dihapus dari Favorit'
                                            : 'Ditambahkan ke Favorit',
                                        snackPosition: SnackPosition.BOTTOM,
                                        duration: const Duration(seconds: 1),
                                        backgroundColor:
                                            Colors.indigo.shade50,
                                      );
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(context, Icons.home, 'Home', true, () {}),
              _navItem(
                context,
                Icons.favorite,
                'Favorites',
                false,
                () => Get.toNamed('/favorites'),
              ),
              _navItem(
                context,
                Icons.person,
                'Profile',
                false,
                () => Get.toNamed('/login'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    IconData icon,
    String label,
    bool active,
    VoidCallback onTap,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(
            icon,
            size: 26,
            color: active
                ? Theme.of(context).primaryColor
                : Colors.grey.shade600,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active
                ? Theme.of(context).primaryColor
                : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

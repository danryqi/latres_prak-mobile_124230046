import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latres_124230046/views/category_view.dart';

import 'models/favorite_amiibo.dart';
import 'controllers/amiibo_controller.dart';
import 'controllers/favorite_controller.dart';

import 'views/amiibo_detail_view.dart';
import 'views/favorite_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(FavoriteAmiiboAdapter());
  await Hive.openBox<FavoriteAmiibo>('favorites');

  Get.put(AmiiboController(), permanent: true);
  Get.put(FavoriteController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nintendo Amiibo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const HomeView()),
        GetPage(name: '/detail', page: () => const AmiiboDetailView()),
        GetPage(name: '/favorites', page: () => const FavoriteView()),
      ],
    );
  }
}

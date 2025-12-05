import 'package:get/route_manager.dart';
import 'package:sign_language_hijaiyah/presentation/screens/camera_screen.dart';
import 'package:sign_language_hijaiyah/presentation/screens/evaluasi_screen.dart';
import 'package:sign_language_hijaiyah/presentation/screens/menu_screen.dart';
import 'package:sign_language_hijaiyah/presentation/screens/image_screen.dart';
import 'package:sign_language_hijaiyah/presentation/screens/splesh_screen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: _Paths.MENU,
      page: () => const MenuPage(),
    ),
    GetPage(
      name: _Paths.CAMERA,
      page: () => const CameraScreen(),
    ),
    GetPage(
      name: _Paths.IMAGE,
      page: () => const ImageScreen(),
    ),
    GetPage(
      name: _Paths.EVALUASI,
      page: () => const EvaluasiScreen(),
    ),
  ];
}

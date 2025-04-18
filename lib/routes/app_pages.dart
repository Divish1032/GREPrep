import 'package:get/get.dart';
import 'package:gre_prep/screens/login/login_view.dart';
import 'package:gre_prep/screens/splash/splash_view.dart';
import '../screens/home/home_view.dart';
import '../screens/settings/settings_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash,     page: () => SplashScreen()),
    GetPage(name: Routes.login,      page: () => LoginView()),
    // GetPage(name: Routes.signup,     page: () => SignupScreen()),
    GetPage(name: Routes.home,       page: () => HomeView()),
    GetPage(name: Routes.settings,   page: () => SettingsView()),
  ];
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gre_prep/screens/auth/forgot_password_screen.dart';
import 'package:gre_prep/screens/auth/login_screen.dart';
import 'package:gre_prep/screens/auth/profile_completion_screen.dart';
import 'package:gre_prep/screens/auth/register_screen.dart';
import 'package:gre_prep/screens/home/home_view.dart';
import 'package:gre_prep/screens/splash/splash_view.dart';
import 'package:gre_prep/services/app_service.dart';

import 'blocs/app/app_bloc.dart';
import 'blocs/auth/auth_bloc.dart';
// import 'firebase_options.dart';
import 'localization/app_translations.dart';
import 'localization/locale_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';
import 'theme/theme_service.dart';
import 'screens/profile/edit_profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // options: DefaultFirebaseOptions.currentPlatform
  );
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => AuthService()),
        RepositoryProvider(create: (context) => AppService()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create:
                (context) => AuthBloc(authService: context.read<AuthService>()),
          ),
          BlocProvider<AppBloc>(
            create: (context) => AppBloc(context.read<AppService>()),
          ),
        ],
        child: GetMaterialApp(
          title: 'GRE Flashcards',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeService.theme,
          locale: LocaleService.locale,
          // ← use saved locale
          fallbackLocale: const Locale('en', 'US'),
          translations: AppTranslations(),
          initialRoute: Routes.splash,
          getPages: [
            GetPage(name: Routes.splash, page: () => const SplashScreen()),
            GetPage(name: Routes.login, page: () => const LoginScreen()),
            GetPage(name: Routes.signup, page: () => const RegisterScreen()),
            GetPage(
              name: Routes.forgotPassword,
              page: () => const ForgotPasswordScreen(),
            ),
            GetPage(
              name: Routes.profileCompletion,
              page: () => const ProfileCompletionScreen(),
            ),
            GetPage(name: Routes.home, page: () => const HomeView()),
            GetPage(
              name: Routes.editProfile,
              page: () => const EditProfileScreen(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'blocs/auth/auth_bloc.dart';
import 'firebase_options.dart';
import 'localization/app_translations.dart';
import 'localization/locale_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';
import 'theme/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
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
        RepositoryProvider(create: (_) => AuthService()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (_) => AuthBloc(
              authService: context.read<AuthService>(),
            ),
          ),
        ],
        child: GetMaterialApp(
          title: 'GRE Flashcards',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeService.theme,
          locale: LocaleService.locale,             // ← use saved locale
          fallbackLocale: const Locale('en', 'US'),
          translations: AppTranslations(),
          initialRoute: Routes.splash,
          getPages: AppPages.pages,
        ),
      ),
    );
  }
}
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/app/app_bloc.dart';
import 'package:gre_prep/screens/auth/forgot_password_screen.dart';
import 'package:gre_prep/screens/auth/login_screen.dart';
import 'package:gre_prep/screens/auth/profile_completion_screen.dart';
import 'package:gre_prep/screens/auth/register_screen.dart';
import 'package:gre_prep/screens/splash/splash_view.dart';
import 'package:gre_prep/services/app_service.dart';

import '../blocs/deck/deck_bloc.dart';
import '../screens/flashcards_deck/flashcards_deck_view.dart';
import '../screens/home/home_view.dart';
import '../screens/profile/edit_profile_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash, page: () => const SplashScreen()),
    GetPage(name: Routes.login, page: () => const LoginScreen()),
    GetPage(name: Routes.signup, page: () => const RegisterScreen()),
    GetPage(name: Routes.forgotPassword, page: () => const ForgotPasswordScreen()),
    GetPage(name: Routes.profileCompletion, page: () => const ProfileCompletionScreen()),
    GetPage(name: Routes.home, page: () => const HomeView()),
    GetPage(
      name: Routes.flashcardsDeck,
      page: () {
        String deckId = Get.parameters['deckId'] ?? '';
        return BlocProvider(
          create:
              (context) =>
                  DeckBloc(context.read<AppBloc>(), context.read<AppService>())..add(InitializeDeckRequested(deckId)),
          child: FlashcardsDeckView(),
        );
      },
    ),
    GetPage(name: Routes.editProfile, page: () => const EditProfileScreen()),
  ];
}

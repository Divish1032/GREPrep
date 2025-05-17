import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/app/app_bloc.dart';
import 'package:gre_prep/screens/login/login_view.dart';
import 'package:gre_prep/screens/splash/splash_view.dart';
import 'package:gre_prep/services/app_service.dart';

import '../blocs/deck/deck_bloc.dart';
import '../screens/flashcards_deck/flashcards_deck_view.dart';
import '../screens/home/home_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash, page: () => SplashScreen()),
    GetPage(name: Routes.login, page: () => LoginView()),
    // GetPage(name: Routes.signup,     page: () => SignupScreen()),
    GetPage(name: Routes.home, page: () => HomeView()),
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
  ];
}

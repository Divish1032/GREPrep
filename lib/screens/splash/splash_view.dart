import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/auth/auth_bloc.dart';
import 'package:gre_prep/constants/colors.dart';
import '../../constants/string.dart';
import '../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize auth check
    context.read<AuthBloc>().add(AuthInitializeRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          if (state.profileIncomplete) {
            // User is authenticated but profile is incomplete
            Get.offAllNamed(Routes.profileCompletion);
          } else {
            // User is authenticated and profile is complete
            Get.offAllNamed(Routes.home);
          }
        } else if (state is Unauthenticated) {
          // User is not authenticated, navigate to login
          Get.offAllNamed(Routes.login);
        }
        // For AuthInitial and AuthLoading states, stay on splash screen
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                AppStrings.appName,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 60.0),
              SpinKitDoubleBounce(
                color: AppColors.accent,
                size: 50.0,
                duration: const Duration(milliseconds: 2200),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

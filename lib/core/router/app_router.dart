import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/features/campaigns/ui/campaigns_screen.dart';
import 'package:give_chain_app/features/charities/ui/charities_screen.dart';
import 'package:give_chain_app/features/login/ui/login_screen.dart';
import 'package:give_chain_app/features/profile/ui/profile_screen.dart';
import 'package:give_chain_app/features/sign_up/ui/signup_screen.dart';
import 'package:give_chain_app/features/splash/ui/splash_screen.dart';
import 'package:give_chain_app/features/splash/ui/welcome_screen.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: Routes.splashScreen,
        builder: (context, state) => const CharitiesScreen(),
      ),
      GoRoute(
        path: Routes.welcomeScreen,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: Routes.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.signUpScreen,
        builder: (context, state) => const SignupScreen(),
      ),
    ],
  );
}

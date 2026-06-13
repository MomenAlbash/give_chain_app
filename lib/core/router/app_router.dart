import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/features/onboarding/ui/splash_screen.dart';
import 'package:give_chain_app/features/splash/ui/welcome_screen.dart';
import 'package:go_router/go_router.dart';
abstract class AppRouter{
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: Routes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.welcomeScreen,
       builder: (context, state) => const WelcomeScreen()),
      
    ],
  );
}
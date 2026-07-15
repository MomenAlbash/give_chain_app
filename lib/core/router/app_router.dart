import 'dart:math';

import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';
import 'package:give_chain_app/features/campaigns/ui/campaign_details_screen.dart';
import 'package:give_chain_app/features/campaigns/ui/campaigns_screen.dart';
import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';
import 'package:give_chain_app/features/cases/ui/case_details_screen.dart';
import 'package:give_chain_app/features/cases/ui/cases_screen.dart';
import 'package:give_chain_app/features/charities/ui/charities_screen.dart';
import 'package:give_chain_app/features/home/ui/home_screen.dart';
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
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.homeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.campaignDetailsScreen,
        builder: (context, state) => CampaignDetailsScreen(
          campaign: state.extra as CampaignDataSummaryModel,
        ),
      ),
      GoRoute(
        path: Routes.campaignsScreen,
        builder: (context, state) => CampaignsScreen(),
      ),
      GoRoute(
        path: Routes.caseDetailsScreen,
        builder: (context, state) =>
            CaseDetailsScreen(caseData: state.extra as CasesDataSummaryModel),
      ),

      GoRoute(
        path: Routes.casesScreen,
        builder: (context, state) => CasesScreen(),
      ),
      GoRoute(
        path: Routes.welcomeScreen,
        builder: (context, state) => const WelcomeScreen(),
      ),

      GoRoute(
        path: Routes.charitiesScreen,
        builder: (context, state) => const CharitiesScreen(),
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

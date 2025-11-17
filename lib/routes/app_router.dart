import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/services/storage_service.dart';
import '../features/authentication/presentation/screens/splash_screen.dart';
import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/signup_screen.dart';
import '../features/profile/presentation/screens/profile_setup_screen.dart';
import '../features/home/presentation/screens/main_navigation_screen.dart';
import '../features/walk_request/presentation/screens/create_walk_request_screen.dart';
import '../features/matching/presentation/screens/finding_walker_screen.dart';
import '../features/tracking/presentation/screens/live_tracking_screen.dart';
import '../features/tracking/presentation/screens/walk_summary_screen.dart';
import '../features/payment/presentation/screens/payment_screen.dart';
import '../features/payment/presentation/screens/wallet_screen.dart';
import '../features/payment/presentation/screens/transaction_history_screen.dart';
import '../features/rating/presentation/screens/rate_walk_screen.dart';
import '../features/rating/presentation/screens/view_ratings_screen.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = StorageService.isLoggedIn();
      final isOnAuthScreen = state.matchedLocation == RouteNames.login ||
          state.matchedLocation == RouteNames.signup;
      
      // Redirect to home if already logged in and trying to access auth screens
      if (isLoggedIn && isOnAuthScreen) {
        return RouteNames.home;
      }
      
      // Redirect to login if not logged in and trying to access protected screens
      if (!isLoggedIn && !isOnAuthScreen && state.matchedLocation != RouteNames.splash) {
        return RouteNames.login;
      }
      
      return null; // No redirect needed
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: RouteNames.profileSetup,
        builder: (context, state) {
          final role = state.extra as String;
          return ProfileSetupScreen(userRole: role);
        },
      ),
      GoRoute(
        path: RouteNames.home,
        builder: (context, state) => const MainNavigationScreen(),
      ),
      GoRoute(
        path: RouteNames.createWalkRequest,
        builder: (context, state) => const CreateWalkRequestScreen(),
      ),
      GoRoute(
        path: RouteNames.findingWalker,
        builder: (context, state) => const FindingWalkerScreen(),
      ),
      GoRoute(
        path: RouteNames.liveTracking,
        builder: (context, state) {
          final params = state.extra as Map<String, String>;
          return LiveTrackingScreen(
            walkRequestId: params['walkRequestId']!,
            wandererId: params['wandererId']!,
            walkerId: params['walkerId']!,
          );
        },
      ),
      GoRoute(
        path: RouteNames.walkSummary,
        builder: (context, state) {
          final session = state.extra;
          return WalkSummaryScreen(walkSession: session as dynamic);
        },
      ),
      GoRoute(
        path: RouteNames.payment,
        builder: (context, state) {
          final params = state.extra as Map<String, dynamic>;
          return PaymentScreen(
            walkSessionId: params['walkSessionId'],
            durationMinutes: params['durationMinutes'],
          );
        },
      ),
      GoRoute(
        path: RouteNames.wallet,
        builder: (context, state) => const WalletScreen(),
      ),
      GoRoute(
        path: RouteNames.transactionHistory,
        builder: (context, state) => const TransactionHistoryScreen(),
      ),
      GoRoute(
        path: RouteNames.rateWalk,
        builder: (context, state) {
          final params = state.extra as Map<String, dynamic>;
          return RateWalkScreen(
            walkSessionId: params['walkSessionId'],
            walkerOrWandererId: params['walkerOrWandererId'],
            walkerOrWandererName: params['walkerOrWandererName'],
            isRatingWalker: params['isRatingWalker'] ?? true,
          );
        },
      ),
      GoRoute(
        path: RouteNames.viewRatings,
        builder: (context, state) {
          final params = state.extra as Map<String, String>;
          return ViewRatingsScreen(
            userId: params['userId']!,
            userName: params['userName']!,
          );
        },
      ),
    ],
  );
}

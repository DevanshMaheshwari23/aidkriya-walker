import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/di/injection.dart';
import 'routes/app_router.dart';
import 'features/authentication/presentation/providers/auth_provider.dart';
import 'features/profile/presentation/providers/profile_provider.dart';
import 'features/walk_request/presentation/providers/walk_request_provider.dart';
import 'features/matching/presentation/providers/matching_provider.dart';
import 'features/tracking/presentation/providers/tracking_provider.dart';
import 'features/payment/presentation/providers/payment_provider.dart';
import 'features/rating/presentation/providers/rating_provider.dart';

class AidKriyaWalkerApp extends StatelessWidget {
  const AidKriyaWalkerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => getIt<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<ProfileProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<WalkRequestProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<MatchingProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<TrackingProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<PaymentProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<RatingProvider>()),
      ],
      child: MaterialApp.router(
        title: 'aidKRIYA Walker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
      ),
    );
  }
}

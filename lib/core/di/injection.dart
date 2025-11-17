import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../network/dio_client.dart';
import '../services/storage_service.dart';
import '../../features/authentication/data/datasources/auth_remote_datasource.dart';
import '../../features/authentication/data/repositories/auth_repository_impl.dart';
import '../../features/authentication/domain/repositories/auth_repository.dart';
import '../../features/authentication/domain/usecases/login_usecase.dart';
import '../../features/authentication/domain/usecases/signup_usecase.dart';
import '../../features/authentication/domain/usecases/logout_usecase.dart';
import '../../features/authentication/presentation/providers/auth_provider.dart';

// Add imports for all other features...

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => await initGetIt();

Future<void> initGetIt() async {
  // Core Services
  await _registerCoreServices();
  
  // Authentication
  await _registerAuthDependencies();
  
  // Profile
  await _registerProfileDependencies();
  
  // Walk Request
  await _registerWalkRequestDependencies();
  
  // Matching
  await _registerMatchingDependencies();
  
  // Tracking
  await _registerTrackingDependencies();
  
  // Payment
  await _registerPaymentDependencies();
  
  // Rating
  await _registerRatingDependencies();
}

Future<void> _registerCoreServices() async {
  // Dio Client
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DioClient>(() => DioClient(getIt<Dio>()));
  
  // Hive
  await Hive.initFlutter();
  final box = await Hive.openBox('app_box');
  getIt.registerLazySingleton<Box>(() => box);
  
  // Firebase (if using)
  // await Firebase.initializeApp();
  // getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  // getIt.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);
  
  // Storage Service
  await StorageService.init();
}

Future<void> _registerAuthDependencies() async {
  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(dioClient: getIt()),
  );
  
  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );
  
  // Use cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => SignupUseCase(getIt()));
  getIt.registerLazySingleton(() => LogoutUseCase(getIt()));
  
  // Provider
  getIt.registerFactory(
    () => AuthProvider(
      loginUseCase: getIt(),
      signupUseCase: getIt(),
      logoutUseCase: getIt(),
    ),
  );
}

Future<void> _registerProfileDependencies() async {
  // Add profile dependencies here
  // Similar pattern to auth
}

Future<void> _registerWalkRequestDependencies() async {
  // Add walk request dependencies here
}

Future<void> _registerMatchingDependencies() async {
  // Add matching dependencies here
}

Future<void> _registerTrackingDependencies() async {
  // Add tracking dependencies here
}

Future<void> _registerPaymentDependencies() async {
  // Add payment dependencies here
}

Future<void> _registerRatingDependencies() async {
  // Add rating dependencies here
}

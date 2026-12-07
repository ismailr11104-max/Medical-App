import 'package:get_it/get_it.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/core/services/network/auth_client_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/password_reset_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/password_reset_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource_impl.dart';
import 'package:medical_app/feature/auth/data/repo/password_reset_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_in_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_up_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/social_auth_repository_impl.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_in_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_up_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/social_auth_repository.dart';
import 'package:medical_app/feature/auth/domain/use_cases/send_reset_otp_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/social_auth_usecase.dart';
import 'package:medical_app/feature/auth/domain/use_cases/update_password_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/verify_reset_otp_use_case.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt di = GetIt.instance;

Future<void> serviceLocator() async {
  di.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(Supabase.instance.client.auth),
  );

  // Sign In
  di.registerLazySingleton<SignInDataSource>(
    () => SignInDataSourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<SignInRepository>(
    () => SignInRepositoryImpl(di<SignInDataSource>()),
  );

  di.registerLazySingleton(() => SignInUseCase(di<SignInRepository>()));

  di.registerFactory(() => SignInCubit(di<SignInUseCase>()));

  // Sign Up
  di.registerLazySingleton<SignUpDataSource>(
    () => SignUpDataSourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<SignUpRepository>(
    () => SignUpRepositoryImpl(di<SignUpDataSource>()),
  );

  di.registerLazySingleton(() => SignUpUseCase(di<SignUpRepository>()));

  di.registerFactory(() => SignUpCubit(di<SignUpUseCase>()));

  // Password Reset
  di.registerLazySingleton<PasswordResetDataSource>(
    () => PasswordResetDataSourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<PasswordResetRepository>(
    () => PasswordResetRepositoryImpl(di<PasswordResetDataSource>()),
  );

  di.registerLazySingleton(
    () => SendResetOtpUseCase(di<PasswordResetRepository>()),
  );

  di.registerLazySingleton(
    () => VerifyResetOtpUseCase(di<PasswordResetRepository>()),
  );

  di.registerLazySingleton(
    () => UpdatePasswordUseCase(di<PasswordResetRepository>()),
  );

  di.registerFactory(
    () => PasswordResetCubit(
      di<SendResetOtpUseCase>(),
      di<VerifyResetOtpUseCase>(),
      di<UpdatePasswordUseCase>(),
    ),
  );
  // Social Auth
  di.registerLazySingleton<SocialAuthDatasource>(
    () => SocialAuthDatasourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<SocialAuthRepository>(
    () => SocialAuthRepositoryImpl(di<SocialAuthDatasource>()),
  );

  di.registerLazySingleton(() => SocialAuthUsecase(di<SocialAuthRepository>()));

  di.registerFactory(() => SocialAuthCubit(di<SocialAuthUsecase>()));
}

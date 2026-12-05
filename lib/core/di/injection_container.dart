import 'package:get_it/get_it.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/core/services/network/auth_client_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_in_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_up_repository_impl.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_in_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_up_repository.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt di = GetIt.instance;

Future<void> serviceLocator() async {
  di.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(Supabase.instance.client.auth),
  );
  di.registerLazySingleton<SignInDataSource>(
    () => SignInDataSourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<SignInRepository>(
    () => SignInRepositoryImpl(di<SignInDataSource>()),
  );

  di.registerLazySingleton(() => SignInUseCase(di<SignInRepository>()));

  di.registerFactory(() => SignInCubit(di<SignInUseCase>()));

  di.registerLazySingleton<SignUpDataSource>(
    () => SignUpDataSourceImpl(di<AuthClient>()),
  );

  di.registerLazySingleton<SignUpRepository>(
    () => SignUpRepositoryImpl(di<SignUpDataSource>()),
  );

  di.registerLazySingleton(() => SignUpUseCase(di<SignUpRepository>()));

  di.registerFactory(() => SignUpCubit(di<SignUpUseCase>()));
}

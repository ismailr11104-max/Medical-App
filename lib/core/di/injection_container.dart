import 'package:get_it/get_it.dart';
import 'package:medical_app/core/services/local_storage_service/local_database.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service_impl.dart';
import 'package:medical_app/core/services/network/auth_client.dart';
import 'package:medical_app/core/services/network/auth_client_impl.dart';
import 'package:medical_app/core/services/network/database_client.dart';
import 'package:medical_app/core/services/network/database_client_impl.dart';
import 'package:medical_app/core/services/network/storage_client.dart';
import 'package:medical_app/core/services/network/storage_client_impl.dart';
import 'package:medical_app/core/services/network/supa_base_realtime_client.dart';
import 'package:medical_app/core/services/network/supa_base_realtime_client_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/password_reset_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/password_reset_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/session_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/session_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_in_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source.dart';
import 'package:medical_app/feature/auth/data/data_source/sign_up_data_source_impl.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource.dart';
import 'package:medical_app/feature/auth/data/data_source/social_auth_datasource_impl.dart';
import 'package:medical_app/feature/auth/data/repo/password_reset_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/session_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_in_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/sign_up_repository_impl.dart';
import 'package:medical_app/feature/auth/data/repo/social_auth_repository_impl.dart';
import 'package:medical_app/feature/auth/domain/repo/password_reset_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/session_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_in_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/sign_up_repository.dart';
import 'package:medical_app/feature/auth/domain/repo/social_auth_repository.dart';
import 'package:medical_app/feature/auth/domain/use_cases/send_reset_otp_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/social_auth_usecase.dart';
import 'package:medical_app/feature/auth/domain/use_cases/update_password_use_case.dart';
import 'package:medical_app/feature/auth/domain/use_cases/verify_reset_otp_use_case.dart';
import 'package:medical_app/feature/auth/presentation/cubit/password_reset/password_reset_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/session_auth/session_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_cubit.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booked_times_local_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booked_times_local_data_source_impl.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booking_local_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booking_local_data_source_impl.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booked_times_remote_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booked_times_remote_data_source_impl.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booking_remote_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booking_remote_data_source_impl.dart';
import 'package:medical_app/feature/booking/data/repo/booked_times_repository_impl.dart';
import 'package:medical_app/feature/booking/data/repo/booking_repository_impl.dart';
import 'package:medical_app/feature/booking/domain/repo/booked_times_repository.dart';
import 'package:medical_app/feature/booking/domain/repo/booking_repository.dart';
import 'package:medical_app/feature/booking/domain/usecase/cancel_appointment_usecase.dart';
import 'package:medical_app/feature/booking/domain/usecase/create_appointment_usecase.dart';
import 'package:medical_app/feature/booking/domain/usecase/get_booked_times_usecase.dart';
import 'package:medical_app/feature/booking/domain/usecase/get_my_appointments_usecase.dart';
import 'package:medical_app/feature/booking/presentation/cubit/booking_cubit.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/conversations_local_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/conversations_local_data_source_impl.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/messages_local_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/local/messages_local_data_source_impl.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/conversations_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/conversations_remote_data_source_impl.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/messages_remote_data_source.dart';
import 'package:medical_app/feature/chat/data/data_sources/remote/messages_remote_data_source_impl.dart';
import 'package:medical_app/feature/chat/data/repo/conversations_repository_impl.dart';
import 'package:medical_app/feature/chat/data/repo/messages_repository_impl.dart';
import 'package:medical_app/feature/chat/domain/repo/conversations_repository.dart';
import 'package:medical_app/feature/chat/domain/repo/messages_repository.dart';
import 'package:medical_app/feature/chat/domain/use_case/create_conversation_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/get_conversations_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/get_messages_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/send_message_usecase.dart';
import 'package:medical_app/feature/chat/domain/use_case/watch_messages_usecase.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/chat_details/chat_details_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/conversations/conversations_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/create_conversation/create_conversation_cubit.dart';
import 'package:medical_app/feature/doctor_details/data/datasources/doctor_details_remote_data_source.dart';
import 'package:medical_app/feature/doctor_details/data/datasources/doctor_details_remote_data_source_impl.dart';
import 'package:medical_app/feature/doctor_details/data/repo/doctor_details_repository_impl.dart';
import 'package:medical_app/feature/doctor_details/domain/repo/doctor_details_repository.dart';
import 'package:medical_app/feature/doctor_details/domain/usecase/get_doctor_details.dart';
import 'package:medical_app/feature/doctor_details/presentation/cubit/doctor_details_cubit.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/specialty_doctors_local_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/specialty_doctors_local_data_source_impl.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/top_rated_doctors_local_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/top_rated_doctors_local_data_source_impl.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/search_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/search_doctors_remote_data_source_impl.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/specialty_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/specialty_doctors_remote_data_source_impl.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/top_rated_doctors_remote_data_source.dart';
import 'package:medical_app/feature/doctors/data/datasources/remote/top_rated_doctors_remote_data_source_impl.dart';
import 'package:medical_app/feature/doctors/data/repo/search_doctors_repository_impl.dart';
import 'package:medical_app/feature/doctors/data/repo/specialty_doctors_repository_impl.dart';
import 'package:medical_app/feature/doctors/data/repo/top_rated_doctors_repository_impl.dart';
import 'package:medical_app/feature/doctors/domain/repo/search_doctors_repository.dart';
import 'package:medical_app/feature/doctors/domain/repo/top_rated_doctors_repository.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_doctors_by_specialty_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_top_rated_doctors_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/search_doctors_usecase.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/cubit_top_doctor/top_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/search_doctor/search_doctor_cubit.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/specialty_doctors/specialty_doctors_cubit.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_remote_data_source.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_remote_data_source_impl.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_storage_data_source.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_storage_data_source_impl.dart';
import 'package:medical_app/feature/profile/data/repo/profile_repository_impl.dart';
import 'package:medical_app/feature/profile/domain/repo/profile_repository.dart';
import 'package:medical_app/feature/profile/domain/usecase/get_profile_usecase.dart';
import 'package:medical_app/feature/profile/domain/usecase/update_profile_usecase.dart';
import 'package:medical_app/feature/profile/domain/usecase/upload_profile_image_usecase.dart';
import 'package:medical_app/feature/profile/presentaion/cubit/profile_cubit.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_local_data_source.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_local_data_source_impl.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_remote_data_source.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_remote_data_source_impl.dart';
import 'package:medical_app/feature/specialties/data/repo/specialty_repository_impl.dart';
import 'package:medical_app/feature/specialties/domain/repo/specialty_repository.dart';
import 'package:medical_app/feature/specialties/domain/usecase/get_specialties_usecase.dart';
import 'package:medical_app/feature/specialties/domain/usecase/watch_specialties_use_case.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../feature/doctors/domain/repo/specialty_doctors_repository.dart';

final GetIt di = GetIt.instance;

Future<void> serviceLocator() async {
  // Auth Client
  di.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(Supabase.instance.client.auth),
  );

  // Database Client
  di.registerLazySingleton<DatabaseClient>(
    () => DatabaseClientImpl(Supabase.instance.client),
  );

  di.registerLazySingleton<SupabaseRealtimeClient>(
    () => SupabaseRealtimeClientImpl(Supabase.instance.client),
  );
  // Storage Client
  di.registerLazySingleton<StorageClient>(
    () => StorageClientImpl(Supabase.instance.client.storage),
  );

  di.registerLazySingleton<LocalDatabase>(() => LocalDatabase());

  di.registerLazySingleton<LocalStorageService>(
    () => LocalStorageServiceImpl(di<LocalDatabase>()),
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

  // Session Auth
  di.registerLazySingleton<SessionDataSource>(
    () => SessionDataSourceImpl(di()),
  );

  di.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(di()),
  );

  di.registerLazySingleton(() => GetCurrentUserUseCase(di()));

  di.registerLazySingleton(() => GetCurrentUserIdUseCase(di()));

  di.registerLazySingleton(() => SignOutUseCase(di<SessionRepository>()));

  di.registerFactory(
    () => SessionCubit(
      getCurrentUserUseCase: di(),
      getCurrentUserIdUseCase: di(),
      signOutUseCase: di(),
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

  // Medical Specialties
  di.registerLazySingleton<SpecialtyRemoteDataSource>(
    () => SpecialtyRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<SpecialtyLocalDataSource>(
    () => SpecialtyLocalDataSourceImpl(di<LocalStorageService>()),
  );

  di.registerLazySingleton<SpecialtyRepository>(
    () => SpecialtyRepositoryImpl(
      di<SpecialtyRemoteDataSource>(),
      di<SpecialtyLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<GetSpecialtiesUseCase>(
    () => GetSpecialtiesUseCase(di<SpecialtyRepository>()),
  );

  di.registerLazySingleton<WatchSpecialtiesUseCase>(
    () => WatchSpecialtiesUseCase(di<SpecialtyRepository>()),
  );

  di.registerFactory<SpecialtyCubit>(
    () => SpecialtyCubit(
      di<GetSpecialtiesUseCase>(),
      di<WatchSpecialtiesUseCase>(),
    ),
  );

  // Doctors

  // Specialty Doctors
  di.registerLazySingleton<SpecialtyDoctorsRemoteDataSource>(
    () => SpecialtyDoctorsRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<SpecialtyDoctorsLocalDataSource>(
    () => SpecialtyDoctorsLocalDataSourceImpl(di<LocalStorageService>()),
  );

  // Search Doctors
  di.registerLazySingleton<SearchDoctorsRemoteDataSource>(
    () => SearchDoctorsRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<TopRatedDoctorsRemoteDataSource>(
    () => TopRatedDoctorsRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<TopRatedDoctorsLocalDataSource>(
    () => TopRatedDoctorsLocalDataSourceImpl(di<LocalStorageService>()),
  );

  di.registerLazySingleton<DoctorDetailsRemoteDataSource>(
    () => DoctorDetailsRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<DoctorDetailsRepository>(
    () => DoctorDetailsRepositoryImpl(di<DoctorDetailsRemoteDataSource>()),
  );

  di.registerLazySingleton<SpecialtyDoctorsRepository>(
    () => SpecialtyDoctorsRepositoryImpl(
      di<SpecialtyDoctorsRemoteDataSource>(),
      di<SpecialtyDoctorsLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<SearchDoctorsRepository>(
    () => SearchDoctorsRepositoryImpl(di<SearchDoctorsRemoteDataSource>()),
  );

  di.registerLazySingleton<TopRatedDoctorsRepository>(
    () => TopRatedDoctorsRepositoryImpl(
      di<TopRatedDoctorsRemoteDataSource>(),
      di<TopRatedDoctorsLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<GetSpecialtyDoctorsUseCase>(
    () => GetSpecialtyDoctorsUseCase(di<SpecialtyDoctorsRepository>()),
  );

  di.registerLazySingleton<GetDoctorDetailsUseCase>(
    () => GetDoctorDetailsUseCase(di<DoctorDetailsRepository>()),
  );

  di.registerLazySingleton<SearchDoctorsUseCase>(
    () => SearchDoctorsUseCase(di<SearchDoctorsRepository>()),
  );

  di.registerLazySingleton<GetTopRatedDoctorsUseCase>(
    () => GetTopRatedDoctorsUseCase(di<TopRatedDoctorsRepository>()),
  );

  di.registerFactory<SpecialtyDoctorsCubit>(
    () => SpecialtyDoctorsCubit(
      di<GetSpecialtyDoctorsUseCase>(),
      di<SpecialtyDoctorsRepository>(),
    ),
  );

  di.registerFactory<DoctorDetailsCubit>(
    () => DoctorDetailsCubit(di<GetDoctorDetailsUseCase>()),
  );

  di.registerFactory<SearchDoctorCubit>(
    () => SearchDoctorCubit(di<SearchDoctorsUseCase>()),
  );
  di.registerFactory<TopDoctorCubit>(
    () => TopDoctorCubit(
      di<GetTopRatedDoctorsUseCase>(),
      di<TopRatedDoctorsRepository>(),
    ),
  );

  // Create Appointment
  di.registerLazySingleton<BookingRemoteDataSource>(
    () => BookingRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  // Booking Local Data Sources
  di.registerLazySingleton<BookingLocalDataSource>(
    () => BookingLocalDataSourceImpl(di<LocalStorageService>()),
  );

  di.registerLazySingleton<BookedTimesLocalDataSource>(
    () => BookedTimesLocalDataSourceImpl(di<LocalStorageService>()),
  );

  di.registerLazySingleton<CreateAppointmentUseCase>(
    () => CreateAppointmentUseCase(di<BookingRepository>()),
  );

  // Get Booked Times
  di.registerLazySingleton<BookedTimesRemoteDataSource>(
    () => BookedTimesRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<BookingRepository>(
    () => BookingRepositoryImpl(
      di<BookingRemoteDataSource>(),
      di<BookingLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<BookedTimesRepository>(
    () => BookedTimesRepositoryImpl(
      di<BookedTimesRemoteDataSource>(),
      di<BookedTimesLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<GetBookedTimesUseCase>(
    () => GetBookedTimesUseCase(di<BookedTimesRepository>()),
  );

  // Booking Cubit
  di.registerFactory<BookingCubit>(
    () => BookingCubit(
      di<CreateAppointmentUseCase>(),
      di<GetCurrentUserIdUseCase>(),
      di<GetBookedTimesUseCase>(),
    ),
  );

  // Booking - Get My Appointments
  di.registerLazySingleton<GetMyAppointmentsUseCase>(
    () => GetMyAppointmentsUseCase(di<BookingRepository>()),
  );

  // Booking - Cancel Appointment
  di.registerLazySingleton<CancelAppointmentUseCase>(
    () => CancelAppointmentUseCase(di<BookingRepository>()),
  );

  // My Appointments Cubit
  di.registerFactory<MyAppointmentsCubit>(
    () => MyAppointmentsCubit(
      di<GetCurrentUserIdUseCase>(),
      di<GetMyAppointmentsUseCase>(),
      di<CancelAppointmentUseCase>(),
    ),
  );

  // PROFILE
  di.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<ProfileStorageDataSource>(
    () => ProfileStorageDataSourceImpl(di<StorageClient>()),
  );

  di.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      di<ProfileRemoteDataSource>(),
      di<ProfileStorageDataSource>(),
      di<SessionDataSource>(),
    ),
  );

  di.registerLazySingleton(() => GetProfileUseCase(di<ProfileRepository>()));

  di.registerLazySingleton(() => UpdateProfileUseCase(di<ProfileRepository>()));

  di.registerLazySingleton(
    () => UploadProfileImageUseCase(di<ProfileRepository>()),
  );

  di.registerFactory(
    () => ProfileCubit(
      di<GetProfileUseCase>(),
      di<UpdateProfileUseCase>(),
      di<UploadProfileImageUseCase>(),
    ),
  );

  di.registerLazySingleton<ConversationsRemoteDataSource>(
    () => ConversationsRemoteDataSourceImpl(di<DatabaseClient>()),
  );

  di.registerLazySingleton<MessagesRemoteDataSource>(
    () => MessagesRemoteDataSourceImpl(
      di<DatabaseClient>(),
      di<SupabaseRealtimeClient>(),
    ),
  );

  // Local Data Sources
  di.registerLazySingleton<ConversationsLocalDataSource>(
    () => ConversationsLocalDataSourceImpl(di<LocalStorageService>()),
  );

  di.registerLazySingleton<MessagesLocalDataSource>(
    () => MessagesLocalDataSourceImpl(di<LocalStorageService>()),
  );

  // Repositories
  di.registerLazySingleton<ConversationsRepository>(
    () => ConversationsRepositoryImpl(
      di<ConversationsRemoteDataSource>(),
      di<ConversationsLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<MessagesRepository>(
    () => MessagesRepositoryImpl(
      di<MessagesRemoteDataSource>(),
      di<MessagesLocalDataSource>(),
    ),
  );

  // Conversation Use Cases
  di.registerLazySingleton(
    () => GetConversationsUseCase(di<ConversationsRepository>()),
  );

  di.registerLazySingleton(
    () => CreateConversationUseCase(di<ConversationsRepository>()),
  );

  // Message Use Cases
  di.registerLazySingleton(() => GetMessagesUseCase(di<MessagesRepository>()));

  di.registerLazySingleton(() => SendMessageUseCase(di<MessagesRepository>()));

  di.registerLazySingleton(
    () => WatchMessagesUseCase(di<MessagesRepository>()),
  );

  // Cubits
  di.registerFactory(
    () => ConversationsCubit(
      di<GetConversationsUseCase>(),
      di<GetCurrentUserIdUseCase>(),
    ),
  );

  di.registerFactory(
    () => CreateConversationCubit(di<CreateConversationUseCase>()),
  );

  di.registerFactory(
    () => ChatDetailsCubit(
      di<GetMessagesUseCase>(),
      di<SendMessageUseCase>(),
      di<WatchMessagesUseCase>(),
      di<GetCurrentUserIdUseCase>(),
    ),
  );
}

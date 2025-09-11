import 'package:bilcosglow/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bilcosglow/features/auth/data/repositories/auth_repositories_impl.dart';
import 'package:bilcosglow/features/auth/domain/repository/auth_repository.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_login.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_sign_up.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_signout.dart';
import 'package:bilcosglow/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bilcosglow/core/secrets/app_secrets.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();
  final supabase = await Supabase.initialize(
    url: AppSecrets.supabaseUrl,
    anonKey: AppSecrets.anonkey,
  );
  serviceLocator.registerLazySingleton(() => supabase.client);
}

void _initAuth() {
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoriesImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(() => UserSignUp(serviceLocator()));
  serviceLocator.registerFactory(() => UserLogin(serviceLocator()));
  serviceLocator.registerLazySingleton(() => UserSignOut(serviceLocator()));

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      userSignUp: serviceLocator(),
      userLogin: serviceLocator(),
      userSignOut: serviceLocator(),
    ),
  );
}

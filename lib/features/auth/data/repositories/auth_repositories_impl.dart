import 'package:bilcosglow/core/error/exception.dart';
import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bilcosglow/features/auth/domain/entities/user.dart';
import 'package:bilcosglow/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

class AuthRepositoriesImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoriesImpl(this.remoteDataSource);
  @override
  Future<Either<Failures, User>> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await remoteDataSource.loginWithEmailPassword(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failures, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await remoteDataSource.signUpWithEmailPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  Future<Either<Failures, User>> _getUser(Future<User> Function() fn) async {
    try {
      final user = await fn();

      return right(user);
    } on sb.AuthException catch (e) {
      return left(Failures(e.message));
    } on ServerException catch (e) {
      return left(Failures(e.message));
    }
  }

  @override
  Future<Either<Failures, void>> signOutUser() async {
    try {
      await remoteDataSource.signoutUser();
      return right(null);
    } catch (e) {
      return left(Failures(e.toString()));
    }
  }
}

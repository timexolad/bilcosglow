import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/core/usecase/no_params.dart';
import 'package:bilcosglow/core/usecase/usecase.dart';
import 'package:bilcosglow/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserSignOut implements Usecase<void, NoParams> {
  final AuthRepository authRepository;

  UserSignOut(this.authRepository);
  @override
  Future<Either<Failures, void>> call(NoParams params) async {
    return await authRepository.signOutUser();
  }
}

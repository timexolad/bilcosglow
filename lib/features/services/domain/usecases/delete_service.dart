import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/domain/repositories/service_repositories.dart';
import 'package:fpdart/fpdart.dart';

class DeleteService {
  final ServiceRepositories repositories;

  DeleteService(this.repositories);

  Future<Either<Failures, void>> call(String id) {
    return repositories.deleteService(id);
  }
}

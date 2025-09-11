import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:bilcosglow/features/services/domain/repositories/service_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UpdateService {
  final ServiceRepositories repositories;

  UpdateService(this.repositories);

  Future<Either<Failures, void>> call(SpaService service) {
    return repositories.updateService(service);
  }
}

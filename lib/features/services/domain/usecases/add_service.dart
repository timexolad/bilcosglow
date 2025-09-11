import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:bilcosglow/features/services/domain/repositories/service_repositories.dart';
import 'package:fpdart/fpdart.dart';

class AddService {
  final ServiceRepositories repositories;

  AddService(this.repositories);

  Future<Either<Failures, void>> call(SpaService service) {
    return repositories.addService(service);
  }
}

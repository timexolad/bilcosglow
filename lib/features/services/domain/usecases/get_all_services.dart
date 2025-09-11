import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:bilcosglow/features/services/domain/repositories/service_repositories.dart';
import 'package:fpdart/fpdart.dart';

class GetAllServices {
  final ServiceRepositories repositories;

  GetAllServices(this.repositories);

  Future<Either<Failures, List<SpaService>>> call() {
    return repositories.getAllServices();
  }
}

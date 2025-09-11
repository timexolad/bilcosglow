import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:fpdart/fpdart.dart';

abstract class ServiceRepositories {
  Future<Either<Failures, List<SpaService>>> getAllServices();
  Future<Either<Failures, Unit>> addService(SpaService service);
  Future<Either<Failures, Unit>> updateService(SpaService service);
  Future<Either<Failures, Unit>> deleteService(String id);
}

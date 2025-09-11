import 'package:bilcosglow/core/error/failures.dart';
import 'package:bilcosglow/features/services/data/datasource/service_remote_datasources.dart';
import 'package:bilcosglow/features/services/data/model/spa_service_model.dart';
import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:bilcosglow/features/services/domain/repositories/service_repositories.dart';
import 'package:fpdart/fpdart.dart';

class ServiceRepositoryImpl implements ServiceRepositories {
  final ServiceRemoteDatasources remoteDatasources;

  ServiceRepositoryImpl({required this.remoteDatasources});

  @override
  Future<Either<Failures, Unit>> addService(SpaService service) async {
    try {
      final model = SpaServiceModel.fromEntity(service);
      await remoteDatasources.addService(model);
      return Either<Failures, Unit>.of(unit);
    } catch (e) {
      return Either<Failures, Unit>.left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> deleteService(String serviceId) async {
    try {
      await remoteDatasources.deleteService(serviceId);
      return Either<Failures, Unit>.of(unit);
    } catch (e) {
      return Either<Failures, Unit>.left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, List<SpaService>>> getAllServices() async {
    try {
      final models = await remoteDatasources.getAllServices();
      final entities = models.map((m) => m.toEntity()).toList();
      return Either<Failures, List<SpaService>>.of(entities);
    } catch (e) {
      return Either<Failures, List<SpaService>>.left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> updateService(SpaService service) async {
    try {
      final model = SpaServiceModel.fromEntity(service);
      await remoteDatasources.updateService(model);
      return Either<Failures, Unit>.of(unit);
    } catch (e) {
      return Either<Failures, Unit>.left(Failures(e.toString()));
    }
  }
}

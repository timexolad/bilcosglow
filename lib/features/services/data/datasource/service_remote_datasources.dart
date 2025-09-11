import 'package:bilcosglow/features/services/data/model/spa_service_model.dart';

abstract class ServiceRemoteDatasources {
  Future<void> addService(SpaServiceModel service);
  Future<List<SpaServiceModel>> getAllServices();
  Future<void> updateService(SpaServiceModel service);
  Future<void> deleteService(String id);
}


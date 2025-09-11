import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:equatable/equatable.dart';

abstract class ServiceEvent extends Equatable {
  const ServiceEvent();

  @override
  List<Object?> get props => [];
}

class LoadAllServices extends ServiceEvent {}

class AddNewService extends ServiceEvent {
  final SpaService service;

  const AddNewService(this.service);

  @override
  List<Object?> get props => [service];
}

class UpdateExistingService extends ServiceEvent {
  final SpaService service;

  const UpdateExistingService(this.service);
  @override
  List<Object?> get props => [service];
}

class DeleteExistingService extends ServiceEvent {
  final String id;

 const DeleteExistingService(this.id);
  @override
  List<Object?> get props => [id];
}

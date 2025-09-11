import 'package:bilcosglow/features/services/domain/usecases/add_service.dart';
import 'package:bilcosglow/features/services/domain/usecases/delete_service.dart';
import 'package:bilcosglow/features/services/domain/usecases/get_all_services.dart';
import 'package:bilcosglow/features/services/domain/usecases/update_services.dart';
import 'package:bilcosglow/features/services/presentation/bloc/service_event.dart';
import 'package:bilcosglow/features/services/presentation/bloc/service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final GetAllServices getAllServices;
  final AddService addService;
  final UpdateService updateService;
  final DeleteService deleteService;

  ServiceBloc({
    required this.getAllServices,
    required this.addService,
    required this.updateService,
    required this.deleteService,
  }) : super(ServiceInitial()) {
    on<LoadAllServices>(_onLoadAllServices);
    on<AddNewService>(_onAddNewService);
    on<UpdateExistingService>(_onUpdateService);
    on<DeleteExistingService>(_onDeleteService);
  }
  Future<void> _onLoadAllServices(
    LoadAllServices event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    final result = await getAllServices();
    result.match(
      (l) => emit(ServiceError(l.message)),
      (r) => emit(ServiceLoaded(r)),
    );
  }

  Future<void> _onAddNewService(
    AddNewService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    final result = await addService(event.service);
    result.match(
      (l) => emit(ServiceError(l.message)),
      (_) => add(LoadAllServices()),
    );
  }

  Future<void> _onUpdateService(
    UpdateExistingService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    final result = await updateService(event.service);
    result.match(
      (l) => emit(ServiceError(l.message)),
      (_) => add(LoadAllServices()),
    );
  }

  Future<void> _onDeleteService(
    DeleteExistingService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    final result = await deleteService(event.id);
    result.match(
      (l) => emit(ServiceError(l.message)),
      (_) => add(LoadAllServices()),
    );
  }
}

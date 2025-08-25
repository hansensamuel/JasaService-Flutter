import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/param/service_device_param.dart';
import 'package:uas_flutter_ti4pa/repo/service_device_repository.dart';
import 'package:uas_flutter_ti4pa/response/service_device_create_response.dart';
import 'package:uas_flutter_ti4pa/response/service_device_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/service_device_update_response.dart';

part 'service_device_create_event.dart';
part 'service_device_create_state.dart';

class ServiceDeviceCreateBloc extends Bloc<ServiceDeviceCreateEvent, ServiceDeviceCreateState> {
  final serviceDeviceRepository = ServiceDeviceRepository();

  ServiceDeviceCreateBloc() : super(ServiceDeviceCreateInitial()) {
    on<ServiceDeviceCreatePressed>(_onServiceDeviceCreatePressed);
    on<ServiceDeviceUpdatePressed>(_onServiceDeviceUpdatePressed);
    on<ServiceDeviceDeletePressed>(_onServiceDeviceDeletePressed);
  }

  Future<void> _onServiceDeviceCreatePressed(
    ServiceDeviceCreatePressed event,
    Emitter<ServiceDeviceCreateState> emit,
  ) async {
    final params = ServiceDeviceParam(
      code: event.serviceDeviceParam.code,
      customerId: event.serviceDeviceParam.customerId,
      deviceId: event.serviceDeviceParam.deviceId,
      damageDescription: event.serviceDeviceParam.damageDescription,
      serviceStatus: event.serviceDeviceParam.serviceStatus,
      status: event.serviceDeviceParam.status,
    );
    emit(ServiceDeviceCreateLoading());
    try {
      ServiceDeviceCreateResponse response =
        await serviceDeviceRepository.addServiceDevice(
          param: params,
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
        );
      emit(ServiceDeviceCreateSuccess(serviceDeviceCreateResponse: response));
    } catch (e) {
      emit(ServiceDeviceCreateError(message: e.toString()));
    }
  }

  FutureOr<void> _onServiceDeviceUpdatePressed(
    ServiceDeviceUpdatePressed event,
    Emitter<ServiceDeviceCreateState> emit,
  ) async {
    final params = ServiceDeviceParam(
      code: event.serviceDeviceParam.code,
      customerId: event.serviceDeviceParam.customerId,
      deviceId: event.serviceDeviceParam.deviceId,
      damageDescription: event.serviceDeviceParam.damageDescription,
      serviceStatus: event.serviceDeviceParam.serviceStatus,
      status: event.serviceDeviceParam.status,
    );
    emit(ServiceDeviceCreateLoading());
    try {
      ServiceDeviceUpdateResponse response = await serviceDeviceRepository.updateServiceDevice(
        id: event.id,
        param: params,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
      );
      emit(ServiceDeviceUpdateSuccess(serviceDeviceUpdateResponse: response));
    } catch (e) {
      emit(ServiceDeviceUpdateError(message: e.toString()));
    }
  }

  FutureOr<void> _onServiceDeviceDeletePressed(
    ServiceDeviceDeletePressed event,
    Emitter<ServiceDeviceCreateState> emit,
  ) async {
    emit(ServiceDeviceCreateLoading());
    try {
      ServiceDeviceDeleteResponse response = await serviceDeviceRepository.deleteServiceDevice(
        id: event.id,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
      );
      emit(ServiceDeviceDeleteSuccess(serviceDeviceDeleteResponse: response, message: 'Data deleted successfully...'));
    } catch (e) {
      emit(ServiceDeviceDeleteError(message: e.toString()));
    }
  }
}

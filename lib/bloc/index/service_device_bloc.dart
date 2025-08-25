import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/models/service_device_model.dart';
import 'package:uas_flutter_ti4pa/repo/service_device_repository.dart';

part 'service_device_event.dart';
part 'service_device_state.dart';

class ServiceDeviceBloc extends Bloc<ServiceDeviceEvent, ServiceDeviceState> {
  final serviceDeviceRepository = ServiceDeviceRepository();

  ServiceDeviceBloc() : super(ServiceDeviceInitial()) {
    on<ServiceDeviceFetched>((event, emit) async {
      emit(ServiceDeviceLoading());
      try {
        List<ServiceDeviceModel> list = await serviceDeviceRepository.getServiceDevices(
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
        );
        emit(ServiceDeviceLoaded(listServiceDevice: list));
      } catch (e) {
        emit(ServiceDeviceError(message: e.toString()));
      }
    });
    }
}

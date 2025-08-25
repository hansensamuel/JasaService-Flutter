part of 'service_device_bloc.dart';

@immutable
sealed class ServiceDeviceState {}

final class ServiceDeviceInitial extends ServiceDeviceState {}

final class ServiceDeviceLoading extends ServiceDeviceState {}

final class ServiceDeviceLoaded extends ServiceDeviceState {
  final List<ServiceDeviceModel> listServiceDevice;
  ServiceDeviceLoaded({required this.listServiceDevice});
}

final class ServiceDeviceError extends ServiceDeviceState {
  final String message;
  ServiceDeviceError({required this.message});
}

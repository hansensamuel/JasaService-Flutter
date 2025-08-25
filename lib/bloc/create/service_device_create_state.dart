part of 'service_device_create_bloc.dart';

@immutable
sealed class ServiceDeviceCreateState {}

final class ServiceDeviceCreateInitial extends ServiceDeviceCreateState {}

final class ServiceDeviceCreateLoading extends ServiceDeviceCreateState {}

final class ServiceDeviceCreateSuccess extends ServiceDeviceCreateState {
  final ServiceDeviceCreateResponse serviceDeviceCreateResponse;

  ServiceDeviceCreateSuccess({required this.serviceDeviceCreateResponse});
}

final class ServiceDeviceCreateError extends ServiceDeviceCreateState {
  final String message;

  ServiceDeviceCreateError({required this.message});
}

final class ServiceDeviceUpdateLoading extends ServiceDeviceCreateState {}

final class ServiceDeviceUpdateSuccess extends ServiceDeviceCreateState {
  final ServiceDeviceUpdateResponse serviceDeviceUpdateResponse;

  ServiceDeviceUpdateSuccess({required this.serviceDeviceUpdateResponse});
}

final class ServiceDeviceUpdateError extends ServiceDeviceCreateState {
  final String message;

  ServiceDeviceUpdateError({required this.message});
}

final class ServiceDeviceDeleteLoading extends ServiceDeviceCreateState {}

final class ServiceDeviceDeleteSuccess extends ServiceDeviceCreateState {
  final ServiceDeviceDeleteResponse serviceDeviceDeleteResponse;
  final String message;

  ServiceDeviceDeleteSuccess({required this.serviceDeviceDeleteResponse, required this.message});
}

final class ServiceDeviceDeleteError extends ServiceDeviceCreateState {
  final String message;

  ServiceDeviceDeleteError({required this.message});
}
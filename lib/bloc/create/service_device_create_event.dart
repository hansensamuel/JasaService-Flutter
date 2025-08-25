part of 'service_device_create_bloc.dart';

@immutable
sealed class ServiceDeviceCreateEvent {}

final class ServiceDeviceCreatePressed extends ServiceDeviceCreateEvent {
  final ServiceDeviceParam serviceDeviceParam;

  ServiceDeviceCreatePressed({required this.serviceDeviceParam});
}

final class ServiceDeviceUpdatePressed extends ServiceDeviceCreateEvent {
  final int id;
  final ServiceDeviceParam serviceDeviceParam;

  ServiceDeviceUpdatePressed({required this.id, required this.serviceDeviceParam});
}

final class ServiceDeviceDeletePressed extends ServiceDeviceCreateEvent {
  final int id;
  
  ServiceDeviceDeletePressed({required this.id});
}

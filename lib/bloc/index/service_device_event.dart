part of 'service_device_bloc.dart';

@immutable
sealed class ServiceDeviceEvent {}

final class ServiceDeviceFetched extends ServiceDeviceEvent {}

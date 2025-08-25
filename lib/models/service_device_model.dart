import 'package:uas_flutter_ti4pa/models/customer_model.dart';
import 'package:uas_flutter_ti4pa/models/device_model.dart';

class ServiceDeviceModel {
  final int? id;
  final String? code;
  final CustomerModel? customer;
  final DeviceModel? device;
  final String? damageDescription;
  final String? serviceStatus;
  final String? status;

  ServiceDeviceModel({
    required this.id,
    required this.code,
    required this.customer,
    required this.device,
    required this.damageDescription,
    required this.serviceStatus,
    required this.status,
  });

  factory ServiceDeviceModel.fromJson(Map<String, dynamic> json) {
    return ServiceDeviceModel(
        id: json['id'],
        code: json['code'],
        customer: CustomerModel.fromJson(json['customer']),
        device: DeviceModel.fromJson(json['device']),
        damageDescription: json['damage_description'],
        serviceStatus: json['service_status'],
        status: json['status']);
  }
}

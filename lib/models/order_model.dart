import 'package:uas_flutter_ti4pa/models/customer_model.dart';
import 'package:uas_flutter_ti4pa/models/device_model.dart';
import 'package:uas_flutter_ti4pa/models/service_type_model.dart';
import 'package:uas_flutter_ti4pa/models/technician_model.dart';

class OrderModel {
  final int? id;
  final CustomerModel? customer;
  final DeviceModel? device;
  final TechnicianModel? technician;
  final ServiceTypeModel? serviceType;
  final String? status;
  final String? priority;

  OrderModel({
    required this.id,
    required this.customer,
    required this.device,
    required this.technician,
    required this.serviceType,
    required this.status,
    required this.priority,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
  return OrderModel(
    id: json['id'],
    customer: json['customer'] is Map<String, dynamic>
        ? CustomerModel.fromJson(json['customer'])
        : null,
    device: json['device'] is Map<String, dynamic>
        ? DeviceModel.fromJson(json['device'])
        : null,
    technician: json['technician'] is Map<String, dynamic>
        ? TechnicianModel.fromJson(json['technician'])
        : null,
    serviceType: json['service_type'] is Map<String, dynamic>
        ? ServiceTypeModel.fromJson(json['service_type'])
        : null,
    status: json['status'],
    priority: json['priority'],
    );
  }
}

import 'package:uas_flutter_ti4pa/models/customer_model.dart';
import 'package:uas_flutter_ti4pa/models/device_model.dart';
import 'package:uas_flutter_ti4pa/models/service_type_model.dart';
import 'package:uas_flutter_ti4pa/models/technician_model.dart';

class OrderResponse {
  final int? id;
  final CustomerModel? customer;
  final DeviceModel? device;
  final TechnicianModel? technician;
  final ServiceTypeModel? serviceType;
  final String? status;
  final String? priority;

  OrderResponse({
    required this.id,
    required this.customer,
    required this.device,
    required this.technician,
    required this.serviceType,
    required this.status,
    required this.priority,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      id: json['id'],
      customer: CustomerModel.fromJson(json['customer']),
      device: DeviceModel.fromJson(json['device']),
      technician: TechnicianModel.fromJson(json['technician']),
      serviceType: ServiceTypeModel.fromJson(json['service_type']),
      status: json['status'],
      priority: json['priority'],
    );
  }
}

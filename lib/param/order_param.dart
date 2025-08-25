class OrderParam {
  final int? customerId;
  final int? deviceId;
  final int? technicianId;
  final int? serviceTypeId;
  final String? status;
  final String? priority;

  OrderParam({
    this.customerId,
    this.deviceId,
    this.technicianId,
    this.serviceTypeId,
    this.status,
    this.priority,
  });

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'device_id': deviceId,
      'technician_id': technicianId,
      'service_type_id': serviceTypeId,
      'status': status,
      'priority': priority,
    };
  }
}

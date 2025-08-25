class ServiceDeviceParam {
  final String? code;
  final int? customerId;
  final int? deviceId;
  final String? damageDescription;
  final String? serviceStatus;
  final String? status;

  ServiceDeviceParam({
    this.code,
    this.customerId,
    this.deviceId,
    this.damageDescription,
    this.serviceStatus,
    this.status});

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'customer_id': customerId,
      'device_id': deviceId,
      'damage_description': damageDescription,
      'service_status': serviceStatus,
      'status': status,
    };
  }
}

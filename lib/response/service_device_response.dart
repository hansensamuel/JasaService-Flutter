class ServiceDeviceResponse {
  final int? id;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final String? specs;
  final int? customerId;

  ServiceDeviceResponse({
    required this.id,
    required this.brand,
    required this.model,
    required this.serialNumber,
    required this.specs,
    required this.customerId,
  });

  factory ServiceDeviceResponse.fromJson(Map<String, dynamic> json) {
    return ServiceDeviceResponse(
      id: json['id'],
      brand: json['brand'],
      model: json['model'],
      serialNumber: json['serial_number'],
        specs: json['specs'],
      customerId: json['customer_id'],
    );
  }
}

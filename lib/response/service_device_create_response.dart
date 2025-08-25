import 'package:uas_flutter_ti4pa/response/service_device_response.dart';

class ServiceDeviceCreateResponse {
  final ServiceDeviceResponse? serviceDeviceResponse;
  final String message;

  ServiceDeviceCreateResponse({
    required this.serviceDeviceResponse,
    required this.message,
});

  factory ServiceDeviceCreateResponse.fromJson(Map<String, dynamic> json) {
    ServiceDeviceResponse? serviceDeviceResponse;
    return ServiceDeviceCreateResponse(
    serviceDeviceResponse:
        json['data'] != null
        ? ServiceDeviceResponse.fromJson(json['data'])
        : serviceDeviceResponse,
    message: json['message']?.toString() ?? 'Data create successfully...',
    );
  }
}
import 'package:uas_flutter_ti4pa/response/service_device_response.dart';

class ServiceDeviceDeleteResponse {
  final ServiceDeviceResponse? serviceDeviceResponse;
  final String message;

  ServiceDeviceDeleteResponse({
    required this.serviceDeviceResponse,
    required this.message,
  });

  factory ServiceDeviceDeleteResponse.fromJson(Map<String, dynamic> json) {
    ServiceDeviceResponse? serviceDeviceResponse;
    return ServiceDeviceDeleteResponse(
      serviceDeviceResponse: json['data'] != null
          ? ServiceDeviceResponse.fromJson(json['data'])
          : serviceDeviceResponse,
      message: json['message']?.toString() ?? 'Data deleted successfully...',
    );
  }
}
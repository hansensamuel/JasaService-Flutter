import 'package:uas_flutter_ti4pa/response/service_device_response.dart';

class ServiceDeviceUpdateResponse {
  final ServiceDeviceResponse? serviceDeviceResponse;
  final String message;

  ServiceDeviceUpdateResponse({
    required this.serviceDeviceResponse,
    required this.message,
  });

  factory ServiceDeviceUpdateResponse.fromJson(Map<String, dynamic> json) {
    ServiceDeviceResponse? serviceDeviceResponse;
    return ServiceDeviceUpdateResponse(
      serviceDeviceResponse: json['data'] != null
          ? ServiceDeviceResponse.fromJson(json['data'])
          : serviceDeviceResponse,
      message: 'Data updated successfully...', 
    );
  }
}
import 'package:uas_flutter_ti4pa/response/order_response.dart';

class OrderDeleteResponse {
  final OrderResponse? orderResponse;
  final String message;

  OrderDeleteResponse({
    required this.orderResponse,
    required this.message,
  });

  factory OrderDeleteResponse.fromJson(Map<String, dynamic> json) {
    OrderResponse? orderResponse;
    return OrderDeleteResponse(
      orderResponse: json['data'] != null
          ? OrderResponse.fromJson(json['data'])
          : orderResponse,
      message: json['message']?.toString() ?? 'Data deleted successfully...',
    );
  }
}
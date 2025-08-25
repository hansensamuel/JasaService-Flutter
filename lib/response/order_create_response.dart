import 'package:uas_flutter_ti4pa/response/order_response.dart';

class OrderCreateResponse {
  final OrderResponse? orderResponse;
  final String message;

  OrderCreateResponse({
    required this.orderResponse,
    required this.message,
  });

  factory OrderCreateResponse.fromJson(Map<String, dynamic> json) {
    OrderResponse? orderResponse;
    return OrderCreateResponse(
      orderResponse:
      json['data'] != null
          ? OrderResponse.fromJson(json['data'])
          : orderResponse,
      message: json['message']?.toString() ?? 'Data create successfully...',
    );
  }
}
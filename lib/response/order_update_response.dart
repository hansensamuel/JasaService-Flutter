import 'package:uas_flutter_ti4pa/response/order_response.dart';

class OrderUpdateResponse {
  final OrderResponse? orderResponse;
  final String message;

  OrderUpdateResponse({
    required this.orderResponse,
    required this.message,
  });

  factory OrderUpdateResponse.fromJson(Map<String, dynamic> json) {
    OrderResponse? orderResponse;
    return OrderUpdateResponse(
      orderResponse: json['data'] != null
          ? OrderResponse.fromJson(json['data'])
          : orderResponse,
      message: 'Data updated successfully...',
    );
  }
}
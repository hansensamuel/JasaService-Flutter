import 'package:uas_flutter_ti4pa/models/order_model.dart';

class PaymentResponse {
  final int? id;
  final OrderModel? order;
  final String? amount;
  final String? method;
  final String? paidOn;

  PaymentResponse({
    required this.id,
    required this.order,
    required this.amount,
    required this.method,
    required this.paidOn,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    return PaymentResponse(
      id: json['id'],
      order: OrderModel.fromJson(json['order']),
      amount: json['amount'],
      method: json['method'],
      paidOn: json['paid_on'],
    );
  }
}

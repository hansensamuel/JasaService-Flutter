import 'package:uas_flutter_ti4pa/models/order_model.dart';

class PaymentModel {
  final int? id;
  final OrderModel? order;
  final String? amount;
  final String? method;
  final String? paidOn;

  PaymentModel({
    required this.id,
    required this.order,
    required this.amount,
    required this.method,
    required this.paidOn,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      order: json['order'] is Map<String, dynamic>
          ? OrderModel.fromJson(json['order'])
          : null,
      amount: json['amount'],
      method: json['method'],
      paidOn: json['paid_on'],
    );
  }
}

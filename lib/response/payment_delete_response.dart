import 'package:uas_flutter_ti4pa/response/payment_response.dart';

class PaymentDeleteResponse {
  final PaymentResponse? paymentResponse;
  final String message;

  PaymentDeleteResponse({
    required this.paymentResponse,
    required this.message,
  });

  factory PaymentDeleteResponse.fromJson(Map<String, dynamic> json) {
    PaymentResponse? paymentResponse;
    return PaymentDeleteResponse(
      paymentResponse: json['data'] != null
          ? PaymentResponse.fromJson(json['data'])
          : paymentResponse,
      message: json['message']?.toString() ?? 'Data deleted successfully...',
    );
  }
}
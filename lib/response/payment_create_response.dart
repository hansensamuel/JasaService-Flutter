import 'package:uas_flutter_ti4pa/response/payment_response.dart';

class PaymentCreateResponse {
  final PaymentResponse? paymentResponse;
  final String message;

  PaymentCreateResponse({
    required this.paymentResponse,
    required this.message,
  });

  factory PaymentCreateResponse.fromJson(Map<String, dynamic> json) {
    PaymentResponse? paymentResponse;
    return PaymentCreateResponse(
      paymentResponse: json['data'] != null
          ? PaymentResponse.fromJson(json['data'])
          : paymentResponse,
      message: json['message']?.toString() ?? 'Data create successfully...',
    );
  }
}
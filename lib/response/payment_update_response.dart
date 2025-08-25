import 'package:uas_flutter_ti4pa/response/payment_response.dart';

class PaymentUpdateResponse {
  final PaymentResponse? paymentResponse;
  final String message;

  PaymentUpdateResponse({
    required this.paymentResponse,
    required this.message,
  });

  factory PaymentUpdateResponse.fromJson(Map<String, dynamic> json) {
    PaymentResponse? paymentResponse;
    return PaymentUpdateResponse(
      paymentResponse: json['data'] != null
          ? PaymentResponse.fromJson(json['data'])
          : paymentResponse,
      message: 'Data updated successfully...',
    );
  }
}
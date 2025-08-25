class PaymentParam {
  final int? orderId;
  final String? amount;
  final String? method;
  final String? paidOn; 

  PaymentParam({
    this.orderId,
    this.amount,
    this.method,
    this.paidOn,
  });

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'amount': amount,
      'method': method,
      'paid_on': paidOn, 
    };
  }
}

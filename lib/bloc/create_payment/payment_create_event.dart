part of 'payment_create_bloc.dart';

@immutable
sealed class PaymentCreateEvent {}

final class PaymentCreatePressed extends PaymentCreateEvent {
  final PaymentParam paymentParam;

  PaymentCreatePressed({required this.paymentParam});
}

final class PaymentUpdatePressed extends PaymentCreateEvent {
  final int id;
  final PaymentParam paymentParam;

  PaymentUpdatePressed({required this.id, required this.paymentParam});
}

final class PaymentDeletePressed extends PaymentCreateEvent {
  final int id;

  PaymentDeletePressed({required this.id});
}

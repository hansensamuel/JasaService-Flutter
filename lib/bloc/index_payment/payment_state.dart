part of 'payment_bloc.dart';

@immutable
sealed class PaymentState {}

final class PaymentInitial extends PaymentState {}

final class PaymentLoading extends PaymentState {}

final class PaymentLoaded extends PaymentState {
  final List<PaymentModel> listPayment;
  PaymentLoaded({required this.listPayment});
}

final class PaymentError extends PaymentState {
  final String message;
  PaymentError({required this.message});
}

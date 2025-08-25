part of 'payment_create_bloc.dart';

@immutable
sealed class PaymentCreateState {}

final class PaymentCreateInitial extends PaymentCreateState {}

final class PaymentCreateLoading extends PaymentCreateState {}

final class PaymentCreateSuccess extends PaymentCreateState {
  final PaymentCreateResponse paymentCreateResponse;

  PaymentCreateSuccess({required this.paymentCreateResponse});
}

final class PaymentCreateError extends PaymentCreateState {
  final String message;

  PaymentCreateError({required this.message});
}

final class PaymentUpdateLoading extends PaymentCreateState {}

final class PaymentUpdateSuccess extends PaymentCreateState {
  final PaymentUpdateResponse paymentUpdateResponse;

  PaymentUpdateSuccess({required this.paymentUpdateResponse});
}

final class PaymentUpdateError extends PaymentCreateState {
  final String message;

  PaymentUpdateError({required this.message});
}

final class PaymentDeleteLoading extends PaymentCreateState {}

final class PaymentDeleteSuccess extends PaymentCreateState {
  final PaymentDeleteResponse paymentDeleteResponse;
  final String message;

  PaymentDeleteSuccess({required this.paymentDeleteResponse, required this.message});
}

final class PaymentDeleteError extends PaymentCreateState {
  final String message;

  PaymentDeleteError({required this.message});
}
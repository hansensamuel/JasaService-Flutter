part of 'payment_bloc.dart';

@immutable
sealed class PaymentEvent {}

final class PaymentFetched extends PaymentEvent {}
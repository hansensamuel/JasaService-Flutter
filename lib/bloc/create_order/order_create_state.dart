part of 'order_create_bloc.dart';

@immutable
sealed class OrderCreateState {}

final class OrderCreateInitial extends OrderCreateState {}

final class OrderCreateLoading extends OrderCreateState {}

final class OrderCreateSuccess extends OrderCreateState {
  final OrderCreateResponse orderCreateResponse;

  OrderCreateSuccess({required this.orderCreateResponse});
}

final class OrderCreateError extends OrderCreateState {
  final String message;

  OrderCreateError({required this.message});
}

final class OrderUpdateLoading extends OrderCreateState {}

final class OrderUpdateSuccess extends OrderCreateState {
  final OrderUpdateResponse orderUpdateResponse;

  OrderUpdateSuccess({required this.orderUpdateResponse});
}

final class OrderUpdateError extends OrderCreateState {
  final String message;

  OrderUpdateError({required this.message});
}

final class OrderDeleteLoading extends OrderCreateState {}

final class OrderDeleteSuccess extends OrderCreateState {
  final OrderDeleteResponse orderDeleteResponse;
  final String message;

  OrderDeleteSuccess({required this.orderDeleteResponse, required this.message});
}

final class OrderDeleteError extends OrderCreateState {
  final String message;

  OrderDeleteError({required this.message});
}

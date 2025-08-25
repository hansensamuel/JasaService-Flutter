part of 'order_create_bloc.dart';

@immutable
sealed class OrderCreateEvent {}

final class OrderCreatePressed extends OrderCreateEvent {
  final OrderParam orderParam;

  OrderCreatePressed({required this.orderParam});
}

final class OrderUpdatePressed extends OrderCreateEvent {
  final int id;
  final OrderParam orderParam;

  OrderUpdatePressed({required this.id, required this.orderParam});
}

final class OrderDeletePressed extends OrderCreateEvent {
  final int id;

  OrderDeletePressed({required this.id});
}

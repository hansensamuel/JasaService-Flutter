import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/param/order_param.dart';
import 'package:uas_flutter_ti4pa/repo/order_repository.dart';
import 'package:uas_flutter_ti4pa/response/order_create_response.dart';
import 'package:uas_flutter_ti4pa/response/order_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/order_update_response.dart';

part 'order_create_event.dart';
part 'order_create_state.dart';

class OrderCreateBloc extends Bloc<OrderCreateEvent, OrderCreateState> {
  final orderRepository = OrderRepository();

  OrderCreateBloc() : super(OrderCreateInitial()) {
    on<OrderCreatePressed>(_onOrderCreatePressed);
    on<OrderUpdatePressed>(_onOrderUpdatePressed);
    on<OrderDeletePressed>(_onOrderDeletePressed);
  }

  Future<void> _onOrderCreatePressed(
      OrderCreatePressed event,
      Emitter<OrderCreateState> emit,
      ) async {
    final params = OrderParam(
      customerId: event.orderParam.customerId,
      deviceId: event.orderParam.deviceId,
      technicianId: event.orderParam.technicianId,
      serviceTypeId: event.orderParam.serviceTypeId,
      status: event.orderParam.status,
      priority: event.orderParam.priority,
    );
    emit(OrderCreateLoading());
    try {
      OrderCreateResponse response = await orderRepository.addOrder(
      param: params,
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
          );
      emit(OrderCreateSuccess(orderCreateResponse: response));
    } catch (e) {
      emit(OrderCreateError(message: e.toString()));
    }
  }

  Future<void> _onOrderUpdatePressed(
      OrderUpdatePressed event,
      Emitter<OrderCreateState> emit,
      ) async {
    final params = OrderParam(
      customerId: event.orderParam.customerId,
      deviceId: event.orderParam.deviceId,
      technicianId: event.orderParam.technicianId,
      serviceTypeId: event.orderParam.serviceTypeId,
      status: event.orderParam.status,
      priority: event.orderParam.priority,
    );
    emit(OrderCreateLoading());
    try {
      OrderUpdateResponse response = await orderRepository.updateOrder(
        id: event.id,
        param: params,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
        );
      emit(OrderUpdateSuccess(orderUpdateResponse: response));
    } catch (e) {
      emit(OrderUpdateError(message: e.toString()));
    }
  }

  Future<void> _onOrderDeletePressed(
      OrderDeletePressed event,
      Emitter<OrderCreateState> emit,
      ) async {
    emit(OrderCreateLoading());
    try {
      OrderDeleteResponse response = await orderRepository.deleteOrder(
        id: event.id,
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
          );
      emit(OrderDeleteSuccess(orderDeleteResponse: response, message: 'Data deleted successfully...'));
    } catch (e) {
      emit(OrderDeleteError(message: e.toString()));
    }
  }
}
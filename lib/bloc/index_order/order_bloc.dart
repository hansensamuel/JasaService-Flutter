import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/models/order_model.dart';
import 'package:uas_flutter_ti4pa/repo/order_repository.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final orderRepository = OrderRepository();

  OrderBloc() : super(OrderInitial()) {
    on<OrderEvent>((event, emit) async {
      emit(OrderLoading());
      try {
        List<OrderModel> list = await orderRepository.getOrders(
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
        );
        emit(OrderLoaded(listOrder: list));
      } catch (e) {
        emit(OrderError(message: e.toString()));
      }
    });
  }
}

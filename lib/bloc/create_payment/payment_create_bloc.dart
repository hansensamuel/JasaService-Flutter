import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/param/payment_param.dart';
import 'package:uas_flutter_ti4pa/repo/payment_repository.dart';
import 'package:uas_flutter_ti4pa/response/payment_create_response.dart';
import 'package:uas_flutter_ti4pa/response/payment_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/payment_update_response.dart';

part 'payment_create_event.dart';
part 'payment_create_state.dart';

class PaymentCreateBloc extends Bloc<PaymentCreateEvent, PaymentCreateState> {
  final paymentRepository = PaymentRepository();

  PaymentCreateBloc() : super(PaymentCreateInitial()) {
    on<PaymentCreatePressed>(_onPaymentCreatePressed);
    on<PaymentUpdatePressed>(_onPaymentUpdatePressed);
    on<PaymentDeletePressed>(_onPaymentDeletePressed);
  }

  Future<void> _onPaymentCreatePressed(
      PaymentCreatePressed event,
      Emitter<PaymentCreateState> emit,
      ) async {
    final params = PaymentParam(
      orderId: event.paymentParam.orderId,
      amount: event.paymentParam.amount,
      method: event.paymentParam.method,
    );
    emit(PaymentCreateLoading());
    try {
      PaymentCreateResponse response = await paymentRepository.addPayment(
        param: params,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
          );
      emit(PaymentCreateSuccess(paymentCreateResponse: response));
    } catch (e) {
      emit(PaymentCreateError(message: e.toString()));
    }
  }

  Future<void> _onPaymentUpdatePressed(
      PaymentUpdatePressed event,
      Emitter<PaymentCreateState> emit,
      ) async {
    final params = PaymentParam(
      orderId: event.paymentParam.orderId,
      amount: event.paymentParam.amount,
      method: event.paymentParam.method,
    );
    emit(PaymentCreateLoading());
    try {
      PaymentUpdateResponse response = await paymentRepository.updatePayment(
        id: event.id,
        param: params,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
      );
      emit(PaymentUpdateSuccess(paymentUpdateResponse: response));
    } catch (e) {
      emit(PaymentUpdateError(message: e.toString()));
    }
  }

  Future<void> _onPaymentDeletePressed(
      PaymentDeletePressed event,
      Emitter<PaymentCreateState> emit,
      ) async {
    emit(PaymentCreateLoading());
    try {
      PaymentDeleteResponse response = await paymentRepository.deletePayment(
        id: event.id,
        token: '5dc892fe438b051172757b462e136df52e01b9d1',
      );
      emit(PaymentDeleteSuccess(paymentDeleteResponse: response,
          message: 'Data deleted successfully...'));
    } catch (e) {
      emit(PaymentDeleteError(message: e.toString()));
    }
  }
}

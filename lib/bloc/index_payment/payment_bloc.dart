import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:uas_flutter_ti4pa/models/payment_model.dart';
import 'package:uas_flutter_ti4pa/repo/payment_repository.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final paymentRepository = PaymentRepository();

  PaymentBloc() : super(PaymentInitial()) {
    on<PaymentEvent>((event, emit) async {
      emit(PaymentLoading());
      try {
        List<PaymentModel> list = await paymentRepository.getPayments(
          token: '5dc892fe438b051172757b462e136df52e01b9d1',
        );
        emit(PaymentLoaded(listPayment: list));
      } catch (e) {
        emit(PaymentError(message: e.toString()));
      }
    });
  }
}

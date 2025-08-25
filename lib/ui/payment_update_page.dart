import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create_payment/payment_create_bloc.dart';
import 'package:uas_flutter_ti4pa/models/order_model.dart';
import 'package:uas_flutter_ti4pa/models/payment_model.dart';
import 'package:uas_flutter_ti4pa/param/payment_param.dart';
import 'package:uas_flutter_ti4pa/repo/order_repository.dart';
import 'package:uas_flutter_ti4pa/repo/payment_repository.dart';

class PaymentUpdatePage extends StatefulWidget {
  final PaymentModel paymentModel;

  const PaymentUpdatePage({super.key, required this.paymentModel});

  @override
  State<PaymentUpdatePage> createState() => _PaymentUpdatePageState();
}

class _PaymentUpdatePageState extends State<PaymentUpdatePage> {
  final globalKey = GlobalKey<FormState>();
  final tecAmount = TextEditingController();

  int? selectedOrderId;
  String? selectedMethod;

  static const List<String> methodList = [
    'Cash', 'Transfer', 'E-Wallet', 'Credit Card'
  ];

  @override
  void initState() {
    final model = widget.paymentModel;
    selectedOrderId = model.order?.id;
    tecAmount.text = model.amount ?? '';
    selectedMethod = model.method ?? methodList[0];
    super.initState();
  }

  @override
  void dispose() {
    tecAmount.dispose();
    super.dispose();
  }

  Future<List<OrderModel>> fetchAvailableOrders() async {
    final orders = await OrderRepository().getOrders(token: '5dc892fe438b051172757b462e136df52e01b9d1');
    final payments = await PaymentRepository().getPayments(token: '5dc892fe438b051172757b462e136df52e01b9d1');
    final usedOrderIds = payments
        .where((p) => p.order != null && p.id != widget.paymentModel.id)
        .map((p) => p.order!.id)
        .toSet();
    // Tampilkan order yang belum pernah dipakai di payment lain, atau order yang sedang di-edit
    return orders.where((o) =>
      !usedOrderIds.contains(o.id) || o.id == widget.paymentModel.order?.id
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ubah Payment'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: globalKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              FutureBuilder<List<OrderModel>>(
                future: fetchAvailableOrders(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Text('Gagal memuat order');
                  }
                  final orders = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedOrderId,
                    decoration: const InputDecoration(labelText: 'Order'),
                    items: orders
                        .map((o) => DropdownMenuItem(
                              value: o.id,
                              child: Text(
                                'Order #${o.id} - ${o.customer?.name ?? '-'}',
                              ),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedOrderId = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Order belum dipilih' : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: tecAmount,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  hintText: 'Nominal pembayaran',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Amount masih kosong' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedMethod,
                decoration: const InputDecoration(labelText: 'Method'),
                items: methodList
                    .map((m) => DropdownMenuItem(
                          value: m,
                          child: Text(m),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedMethod = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              BlocListener<PaymentCreateBloc, PaymentCreateState>(
                listener: (context, state) {
                  if (state is PaymentUpdateSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.paymentUpdateResponse.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is PaymentCreateError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  } else if (state is PaymentDeleteSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is PaymentDeleteError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  }
                },
                child: BlocBuilder<PaymentCreateBloc, PaymentCreateState>(
                  builder: (context, state) {
                    if (state is PaymentCreateLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (globalKey.currentState!.validate()) {
                            final param = PaymentParam(
                              orderId: selectedOrderId,
                              amount: tecAmount.text,
                              method: selectedMethod,
                            );
                            context.read<PaymentCreateBloc>().add(
                              PaymentUpdatePressed(
                                id: widget.paymentModel.id!,
                                paymentParam: param,
                              ),
                            );
                          }
                        },
                        child: const Text('Ubah'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.read<PaymentCreateBloc>().add(
                    PaymentDeletePressed(id: widget.paymentModel.id!),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[400],
                ),
                child: const Text('Hapus'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create_order/order_create_bloc.dart';
import 'package:uas_flutter_ti4pa/models/order_model.dart';
import 'package:uas_flutter_ti4pa/models/customer_model.dart';
import 'package:uas_flutter_ti4pa/models/device_model.dart';
import 'package:uas_flutter_ti4pa/models/technician_model.dart';
import 'package:uas_flutter_ti4pa/models/service_type_model.dart';
import 'package:uas_flutter_ti4pa/param/order_param.dart';
import 'package:uas_flutter_ti4pa/repo/customer_repository.dart';
import 'package:uas_flutter_ti4pa/repo/device_repository.dart';
import 'package:uas_flutter_ti4pa/repo/technician_repository.dart';
import 'package:uas_flutter_ti4pa/repo/service_type_repository.dart';

class OrderUpdatePage extends StatefulWidget {
  final OrderModel orderModel;

  const OrderUpdatePage({super.key, required this.orderModel});

  @override
  State<OrderUpdatePage> createState() => _OrderUpdatePageState();
}

class _OrderUpdatePageState extends State<OrderUpdatePage> {
  final globalKey = GlobalKey<FormState>();

  int? selectedCustomerId;
  int? selectedDeviceId;
  int? selectedTechnicianId;
  int? selectedServiceTypeId;
  String? selectedStatus;
  String? selectedPriority;

  static const List<String> statusList = [
    'Pending', 'In Progress', 'Completed', 'Cancelled'
  ];
  static const List<String> priorityList = [
    'Normal', 'Low', 'High'
  ];

  @override
  void initState() {
    final model = widget.orderModel;
    selectedCustomerId = model.customer?.id;
    selectedDeviceId = model.device?.id;
    selectedTechnicianId = model.technician?.id;
    selectedServiceTypeId = model.serviceType?.id;
    selectedStatus = model.status ?? statusList[0];
    selectedPriority = model.priority ?? priorityList[0];
    super.initState();
  }

  Future<List<CustomerModel>> fetchCustomers() async {
    return await CustomerRepository().getCustomers();
  }

  Future<List<DeviceModel>> fetchDevices() async {
    return await DeviceRepository().getDevices();
  }

  Future<List<TechnicianModel>> fetchTechnicians() async {
    return await TechnicianRepository().getTechnicians();
  }

  Future<List<ServiceTypeModel>> fetchServiceTypes() async {
    return await ServiceTypeRepository().getServiceTypes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ubah Order'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: globalKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              FutureBuilder<List<CustomerModel>>(
                future: fetchCustomers(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Text('Gagal memuat customer');
                  }
                  final customers = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedCustomerId,
                    decoration: const InputDecoration(labelText: 'Customer'),
                    items: customers
                        .map((c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name ?? '-'),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCustomerId = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'Customer belum dipilih' : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              FutureBuilder<List<DeviceModel>>(
                future: fetchDevices(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Text('Gagal memuat device');
                  }
                  final devices = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedDeviceId,
                    decoration: const InputDecoration(labelText: 'Device'),
                    items: devices
                        .map((d) => DropdownMenuItem(
                      value: d.id,
                      child: Text('${d.brand ?? '-'} ${d.model ?? '-'}'),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedDeviceId = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'Device belum dipilih' : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              FutureBuilder<List<TechnicianModel>>(
                future: fetchTechnicians(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Text('Gagal memuat teknisi');
                  }
                  final technicians = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedTechnicianId,
                    decoration: const InputDecoration(labelText: 'Technician'),
                    items: technicians
                        .map((t) => DropdownMenuItem(
                      value: t.id,
                      child: Text(t.user ?? '-'),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedTechnicianId = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'Technician belum dipilih' : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              FutureBuilder<List<ServiceTypeModel>>(
                future: fetchServiceTypes(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Text('Gagal memuat service type');
                  }
                  final serviceTypes = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedServiceTypeId,
                    decoration: const InputDecoration(labelText: 'Service Type'),
                    items: serviceTypes
                        .map((s) => DropdownMenuItem(
                      value: s.id,
                      child: Text(s.name ?? '-'),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedServiceTypeId = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'Service type belum dipilih' : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: const InputDecoration(labelText: 'Status'),
                items: statusList
                    .map((s) => DropdownMenuItem(
                  value: s,
                  child: Text(s),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedStatus = value;
                  });
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedPriority,
                decoration: const InputDecoration(labelText: 'Priority'),
                items: priorityList
                    .map((s) => DropdownMenuItem(
                  value: s,
                  child: Text(s),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedPriority = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              BlocListener<OrderCreateBloc, OrderCreateState>(
                listener: (context, state) {
                  if (state is OrderUpdateSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.orderUpdateResponse.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is OrderCreateError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  } else if (state is OrderDeleteSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is OrderDeleteError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  }
                },
                child: BlocBuilder<OrderCreateBloc, OrderCreateState>(
                  builder: (context, state) {
                    if (state is OrderCreateLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (globalKey.currentState!.validate()) {
                            final param = OrderParam(
                              customerId: selectedCustomerId,
                              deviceId: selectedDeviceId,
                              technicianId: selectedTechnicianId,
                              serviceTypeId: selectedServiceTypeId,
                              status: selectedStatus,
                              priority: selectedPriority,
                            );
                            context.read<OrderCreateBloc>().add(
                              OrderUpdatePressed(
                                id: widget.orderModel.id!,
                                orderParam: param,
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
                  context.read<OrderCreateBloc>().add(
                    OrderDeletePressed(id: widget.orderModel.id!),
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
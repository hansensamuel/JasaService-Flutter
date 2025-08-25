import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create/service_device_create_bloc.dart';
import 'package:uas_flutter_ti4pa/models/service_device_model.dart';
import 'package:uas_flutter_ti4pa/param/service_device_param.dart';

class ServiceDeviceUpdatePage extends StatefulWidget {
  final ServiceDeviceModel serviceDeviceModel;

  const ServiceDeviceUpdatePage({super.key, required this.serviceDeviceModel});

  @override
  State<ServiceDeviceUpdatePage> createState() => _ServiceDeviceUpdatePageState();
}

class _ServiceDeviceUpdatePageState extends State<ServiceDeviceUpdatePage> {
  final tecCode = TextEditingController();
  final tecDamageDescription = TextEditingController();
  final globalKey = GlobalKey<FormState>();

  int? selectedCustomerId;
  int? selectedDeviceId;
  String? selectedServiceStatus;
  String? selectedStatus;

  static const List<String> serviceStatusList = [
    'Masuk', 'Proses', 'Selesai', 'Diambil'
  ];
  static const List<String> statusList = [
    'Aktif', 'Tidak Aktif'
  ];

  @override
  void initState() {
    final model = widget.serviceDeviceModel;
    tecCode.text = model.code ?? '';
    tecDamageDescription.text = model.damageDescription ?? '';
    selectedCustomerId = model.customer?.id;
    selectedDeviceId = model.device?.id;
    selectedServiceStatus = model.serviceStatus ?? serviceStatusList[0];
    selectedStatus = model.status ?? statusList[0];
    super.initState();
  }

  @override
  void dispose() {
    tecCode.dispose();
    tecDamageDescription.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ubah Service Device'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: globalKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              TextFormField(
                controller: tecCode,
                decoration: const InputDecoration(
                  labelText: 'Kode',
                  hintText: 'Kode unik perangkat',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Kode masih kosong' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: selectedCustomerId,
                decoration: const InputDecoration(labelText: 'Customer'),
                items: [
                  if (widget.serviceDeviceModel.customer != null)
                    DropdownMenuItem(
                      value: widget.serviceDeviceModel.customer!.id,
                      child: Text(widget.serviceDeviceModel.customer!.name ?? '-'),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedCustomerId = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Customer belum dipilih' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: selectedDeviceId,
                decoration: const InputDecoration(labelText: 'Device'),
                items: [
                  if (widget.serviceDeviceModel.device != null)
                    DropdownMenuItem(
                      value: widget.serviceDeviceModel.device!.id,
                      child: Text(
                        '${widget.serviceDeviceModel.device!.brand ?? '-'} ${widget.serviceDeviceModel.device!.model ?? '-'}',
                      ),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedDeviceId = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Device belum dipilih' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: tecDamageDescription,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Kerusakan',
                  hintText: 'Deskripsi kerusakan',
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Deskripsi kerusakan masih kosong'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedServiceStatus,
                decoration: const InputDecoration(labelText: 'Service Status'),
                items: serviceStatusList
                    .map((s) => DropdownMenuItem(
                          value: s,
                          child: Text(s),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedServiceStatus = value;
                  });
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
              const SizedBox(height: 20),
              BlocListener<ServiceDeviceCreateBloc, ServiceDeviceCreateState>(
                listener: (context, state) {
                  if (state is ServiceDeviceUpdateSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.serviceDeviceUpdateResponse.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is ServiceDeviceUpdateError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  } else if (state is ServiceDeviceDeleteSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is ServiceDeviceDeleteError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  }
                },
                child: BlocBuilder<ServiceDeviceCreateBloc, ServiceDeviceCreateState>(
                  builder: (context, state) {
                    if (state is ServiceDeviceCreateLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (globalKey.currentState!.validate()) {
                            ServiceDeviceParam params = ServiceDeviceParam(
                              code: tecCode.text,
                              customerId: selectedCustomerId,
                              deviceId: selectedDeviceId,
                              damageDescription: tecDamageDescription.text,
                              serviceStatus: selectedServiceStatus,
                              status: selectedStatus,
                            );
                            context.read<ServiceDeviceCreateBloc>().add(
                              ServiceDeviceUpdatePressed(
                                id: widget.serviceDeviceModel.id!,
                                serviceDeviceParam: params,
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
                  context.read<ServiceDeviceCreateBloc>().add(
                    ServiceDeviceDeletePressed(id: widget.serviceDeviceModel.id!),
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
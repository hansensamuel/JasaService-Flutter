import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create/service_device_create_bloc.dart';
import 'package:uas_flutter_ti4pa/models/customer_model.dart';
import 'package:uas_flutter_ti4pa/models/device_model.dart';
import 'package:uas_flutter_ti4pa/param/service_device_param.dart';
import 'package:uas_flutter_ti4pa/repo/customer_repository.dart';
import 'package:uas_flutter_ti4pa/repo/device_repository.dart';

class ServiceDeviceCreatePage extends StatefulWidget {
  const ServiceDeviceCreatePage({super.key});

  @override
  State<ServiceDeviceCreatePage> createState() => _ServiceDeviceCreatePageState();
}

class _ServiceDeviceCreatePageState extends State<ServiceDeviceCreatePage> {
  final tecCode = TextEditingController();
  final tecDamageDescription = TextEditingController();
  final globalKey = GlobalKey<FormState>();

  int? selectedCustomerId;
  int? selectedDeviceId;
  String? selectedServiceStatus = serviceStatusList[0];
  String? selectedStatus = statusList[0];

  static const List<String> serviceStatusList = [
    'Masuk', 'Proses', 'Selesai', 'Diambil'
  ];
  static const List<String> statusList = [
    'Aktif', 'Tidak Aktif'
  ];

  @override
  void dispose() {
    tecCode.dispose();
    tecDamageDescription.dispose();
    super.dispose();
  }

  Future<List<CustomerModel>> fetchCustomers() async {
    // Ganti dengan repository Anda
    return await CustomerRepository().getCustomers();
  }

  Future<List<DeviceModel>> fetchDevices() async {
    // Ganti dengan repository Anda
    return await DeviceRepository().getDevices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Service Device'),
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
                decoration: InputDecoration(
                  labelText: 'Kode',
                  hintText: 'Kode unik perangkat',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Kode masih kosong' : null,
              ),
              SizedBox(height: 12),
              FutureBuilder<List<CustomerModel>>(
                future: fetchCustomers(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return Text('Gagal memuat customer');
                  }
                  final customers = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedCustomerId,
                    decoration: InputDecoration(labelText: 'Customer'),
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
              SizedBox(height: 12),
              FutureBuilder<List<DeviceModel>>(
                future: fetchDevices(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return LinearProgressIndicator();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return Text('Gagal memuat device');
                  }
                  final devices = snapshot.data!;
                  return DropdownButtonFormField<int>(
                    value: selectedDeviceId,
                    decoration: InputDecoration(labelText: 'Device'),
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
              SizedBox(height: 12),
              TextFormField(
                controller: tecDamageDescription,
                decoration: InputDecoration(
                  labelText: 'Deskripsi Kerusakan',
                  hintText: 'Deskripsi kerusakan',
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Deskripsi kerusakan masih kosong'
                    : null,
              ),
              SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedServiceStatus,
                decoration: InputDecoration(labelText: 'Service Status'),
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
              SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: InputDecoration(labelText: 'Status'),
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
              SizedBox(height: 20),
              BlocListener<ServiceDeviceCreateBloc, ServiceDeviceCreateState>(
                listener: (context, state) {
                  if (state is ServiceDeviceCreateSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Successfully added data...'),
                        backgroundColor: Colors.green.shade900,
                      ),
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context, true);
                    });
                  } else if (state is ServiceDeviceCreateError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Gagal menambah service device'),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  }
                },
                child: BlocBuilder<ServiceDeviceCreateBloc, ServiceDeviceCreateState>(
                  builder: (context, state) {
                    if (state is ServiceDeviceCreateLoading) {
                      return Center(child: CircularProgressIndicator());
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
                              ServiceDeviceCreatePressed(
                                serviceDeviceParam: params,
                              ),
                            );
                          }
                        },
                        child: Text('Simpan'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create/service_device_create_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/index/service_device_bloc.dart';
import 'package:uas_flutter_ti4pa/models/service_device_model.dart';
import 'package:uas_flutter_ti4pa/ui/service_device_create_page.dart';
import 'package:uas_flutter_ti4pa/ui/service_device_update_page.dart';

class ServiceDevicePage extends StatefulWidget {
  const ServiceDevicePage({super.key});

  @override
  State<ServiceDevicePage> createState() => _ServiceDevicePageState();
}

class _ServiceDevicePageState extends State<ServiceDevicePage> {
  // Filter variables
  String _searchQuery = '';
  String _selectedServiceStatus = 'Semua';
  String _selectedStatus = 'Semua';
  bool _isFilterVisible = false;

  static const List<String> serviceStatusList = [
    'Semua', 'Masuk', 'Proses', 'Selesai', 'Diambil'
  ];

  static const List<String> statusList = [
    'Semua', 'Aktif', 'Tidak Aktif'
  ];

  Color _statusColor(String? status) {
    switch (status) {
      case 'Proses':
        return Colors.orange;
      case 'Selesai':
        return Colors.green;
      case 'Diambil':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _statusIcon(String? status) {
    switch (status) {
      case 'Proses':
        return Icons.settings;
      case 'Selesai':
        return Icons.check_circle;
      case 'Diambil':
        return Icons.assignment_turned_in;
      default:
        return Icons.device_unknown;
    }
  }

  List<ServiceDeviceModel> _filterDevices(List<ServiceDeviceModel> devices) {
    return devices.where((device) {
      // Filter berdasarkan search query (code, damage description, customer name)
      bool matchesSearch = _searchQuery.isEmpty ||
          (device.code?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (device.damageDescription?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (device.customer?.name?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);

      // Filter berdasarkan service status
      bool matchesServiceStatus = _selectedServiceStatus == 'Semua' ||
          device.serviceStatus == _selectedServiceStatus;

      // Filter berdasarkan status
      bool matchesStatus = _selectedStatus == 'Semua' ||
          device.status == _selectedStatus;

      return matchesSearch && matchesServiceStatus && matchesStatus;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchQuery = '';
      _selectedServiceStatus = 'Semua';
      _selectedStatus = 'Semua';
    });
  }

  Widget _buildFilterSection() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: _isFilterVisible ? null : 0,
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Data',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Service Status Filter
              DropdownButtonFormField<String>(
                value: _selectedServiceStatus,
                decoration: const InputDecoration(
                  labelText: 'Service Status',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: serviceStatusList.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedServiceStatus = value ?? 'Semua';
                  });
                },
              ),
              const SizedBox(height: 12),

              // Status Filter
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: statusList.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value ?? 'Semua';
                  });
                },
              ),
              const SizedBox(height: 12),

              // Reset Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _resetFilters,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset Filter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[600],
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari berdasarkan kode, deskripsi, atau nama customer...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {
              setState(() {
                _isFilterVisible = !_isFilterVisible;
              });
            },
            icon: Icon(
              _isFilterVisible ? Icons.filter_list_off : Icons.filter_list,
              color: _isFilterVisible ? Colors.blue : Colors.grey,
            ),
            tooltip: 'Filter Data',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Device'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ServiceDeviceBloc>().add(ServiceDeviceFetched());
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Data',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (context) => ServiceDeviceCreateBloc(),
                child: ServiceDeviceCreatePage(),
              ),
            ),
          ).then((result) {
            if (result == true) {
              context.read<ServiceDeviceBloc>().add(ServiceDeviceFetched());
            }
          });
        },
        child: const Icon(Icons.add),
        tooltip: 'Tambah Service Device',
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterSection(),
          Expanded(
            child: BlocBuilder<ServiceDeviceBloc, ServiceDeviceState>(
              builder: (context, state) {
                if (state is ServiceDeviceInitial || state is ServiceDeviceLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ServiceDeviceLoaded) {
                  final filteredDevices = _filterDevices(state.listServiceDevice);

                  if (filteredDevices.isEmpty && state.listServiceDevice.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada data yang sesuai dengan filter',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: _resetFilters,
                            child: const Text('Reset Filter'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (filteredDevices.isEmpty) {
                    return const Center(child: Text('Data masih kosong...'));
                  }

                  return Column(
                    children: [
                      // Filter status info
                      if (_searchQuery.isNotEmpty ||
                          _selectedServiceStatus != 'Semua' ||
                          _selectedStatus != 'Semua')
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Menampilkan ${filteredDevices.length} dari ${state.listServiceDevice.length} data',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredDevices.length,
                          itemBuilder: (context, index) {
                            final ServiceDeviceModel device = filteredDevices[index];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: _statusColor(device.serviceStatus),
                                  child: Icon(
                                    _statusIcon(device.serviceStatus),
                                    color: Colors.white,
                                  ),
                                ),
                                title: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    children: [
                                      TextSpan(text: device.code ?? '-'),
                                      if (device.customer?.name != null) ...[
                                        const TextSpan(
                                          text: ' • ',
                                          style: TextStyle(fontWeight: FontWeight.normal),
                                        ),
                                        TextSpan(
                                          text: device.customer!.name!,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      device.damageDescription ?? '-',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    if (device.device != null)
                                      Text(
                                        '${device.device!.brand ?? ''} ${device.device!.model ?? ''}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                  ],
                                ),
                                trailing: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: _statusColor(device.serviceStatus).withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        device.serviceStatus ?? '-',
                                        style: TextStyle(
                                          color: _statusColor(device.serviceStatus),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: device.status == 'Aktif'
                                            ? Colors.green.withOpacity(0.2)
                                            : Colors.red.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        device.status ?? '-',
                                        style: TextStyle(
                                          color: device.status == 'Aktif'
                                              ? Colors.green[700]
                                              : Colors.red[700],
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider(
                                        create: (context) => ServiceDeviceCreateBloc(),
                                        child: ServiceDeviceUpdatePage(serviceDeviceModel: device),
                                      ),
                                    ),
                                  ).then((result) {
                                    if (result == true) {
                                      context.read<ServiceDeviceBloc>().add(ServiceDeviceFetched());
                                    }
                                  });
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                } else if (state is ServiceDeviceError) {
                  return Center(child: Text(state.message));
                }
                return Container();
              },
            ),
          ),
        ],
      ),
    );
  }
}
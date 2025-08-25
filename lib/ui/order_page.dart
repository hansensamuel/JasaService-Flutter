import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/models/order_model.dart';
import 'package:uas_flutter_ti4pa/ui/order_update_page.dart';
import '../bloc/index_order/order_bloc.dart';
import 'package:uas_flutter_ti4pa/ui/order_create_page.dart';
import 'package:uas_flutter_ti4pa/bloc/create_order/order_create_bloc.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  String _searchQuery = '';
  String _selectedStatus = 'Semua';
  String _selectedPriority = 'Semua';
  bool _isFilterVisible = false;

  static const List<String> statusList = [
    'Semua', 'Pending', 'In Progress', 'Completed', 'Cancelled'
  ];

  static const List<String> priorityList = [
    'Semua', 'Low', 'Normal', 'High'
  ];

  Color _statusColor(String? status) {
    switch (status) {
      case 'In Progress':
        return Colors.orange;
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _statusIcon(String? status) {
    switch (status) {
      case 'In Progress':
        return Icons.settings;
      case 'Completed':
        return Icons.check_circle;
      case 'Cancelled':
        return Icons.cancel;
      default:
        return Icons.device_unknown;
    }
  }

  List<OrderModel> _filterOrders(List<OrderModel> orders) {
    return orders.where((order) {
      // Filter berdasarkan search query (customer, device, status, priority)
      bool matchesSearch = _searchQuery.isEmpty ||
          (order.customer?.name?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (order.device?.brand?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (order.device?.model?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (order.status?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (order.priority?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);

      // Filter berdasarkan status
      bool matchesStatus = _selectedStatus == 'Semua' ||
          order.status == _selectedStatus;

      // Filter berdasarkan priority
      bool matchesPriority = _selectedPriority == 'Semua' ||
          order.priority == _selectedPriority;

      return matchesSearch && matchesStatus && matchesPriority;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchQuery = '';
      _selectedStatus = 'Semua';
      _selectedPriority = 'Semua';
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

              // Priority Filter
              DropdownButtonFormField<String>(
                value: _selectedPriority,
                decoration: const InputDecoration(
                  labelText: 'Priority',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: priorityList.map((priority) {
                  return DropdownMenuItem(
                    value: priority,
                    child: Text(priority),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPriority = value ?? 'Semua';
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
                hintText: 'Cari customer, device, status, priority...',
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
        title: const Text('Order'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<OrderBloc>().add(OrderFetched());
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
                create: (context) => OrderCreateBloc(),
                child: const OrderCreatePage(),
              ),
            ),
          ).then((result) {
            if (result == true) {
              context.read<OrderBloc>().add(OrderFetched());
            }
          });
        },
        child: const Icon(Icons.add),
        tooltip: 'Tambah Order',
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterSection(),
          Expanded(
            child: BlocBuilder<OrderBloc, OrderState>(
              builder: (context, state) {
                if (state is OrderInitial || state is OrderLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is OrderLoaded) {
                  final filteredOrders = _filterOrders(state.listOrder);

                  if (filteredOrders.isEmpty && state.listOrder.isNotEmpty) {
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

                  if (filteredOrders.isEmpty) {
                    return const Center(child: Text('Data masih kosong...'));
                  }

                  return Column(
                    children: [
                      // Filter status info
                      if (_searchQuery.isNotEmpty ||
                          _selectedStatus != 'Semua' ||
                          _selectedPriority != 'Semua')
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Menampilkan ${filteredOrders.length} dari ${state.listOrder.length} data',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredOrders.length,
                          itemBuilder: (context, index) {
                            final OrderModel order = filteredOrders[index];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: _statusColor(order.status),
                                  child: Icon(
                                    _statusIcon(order.status),
                                    color: Colors.white,
                                  ),
                                ),
                                title: Text(
                                  order.customer?.name ?? '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${order.device?.brand ?? ''} ${order.device?.model ?? ''}',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    Text(
                                      'Status: ${order.status ?? '-'} | Priority: ${order.priority ?? '-'}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider(
                                        create: (context) => OrderCreateBloc(),
                                        child: OrderUpdatePage(orderModel: order),
                                      ),
                                    ),
                                  ).then((result) {
                                    if (result == true) {
                                      context.read<OrderBloc>().add(OrderFetched());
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
                } else if (state is OrderError) {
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
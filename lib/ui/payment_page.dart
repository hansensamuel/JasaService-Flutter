import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/create_payment/payment_create_bloc.dart';
import 'package:uas_flutter_ti4pa/bloc/index_payment/payment_bloc.dart';
import 'package:uas_flutter_ti4pa/models/payment_model.dart';
import 'package:uas_flutter_ti4pa/ui/payment_create_page.dart';
import 'package:uas_flutter_ti4pa/ui/payment_update_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _searchQuery = '';
  String _selectedMethod = 'Semua';
  bool _isFilterVisible = false;

  static const List<String> methodList = [
    'Semua', 'Cash', 'Transfer', 'E-Wallet', 'Credit Card'
  ];

  List<PaymentModel> _filterPayments(List<PaymentModel> payments) {
    return payments.where((payment) {
      bool matchesSearch = _searchQuery.isEmpty ||
          (payment.order?.customer?.name?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (payment.amount?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (payment.method?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);

      bool matchesMethod = _selectedMethod == 'Semua' ||
          payment.method == _selectedMethod;

      return matchesSearch && matchesMethod;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchQuery = '';
      _selectedMethod = 'Semua';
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
              DropdownButtonFormField<String>(
                value: _selectedMethod,
                decoration: const InputDecoration(
                  labelText: 'Method',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: methodList.map((method) {
                  return DropdownMenuItem(
                    value: method,
                    child: Text(method),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMethod = value ?? 'Semua';
                  });
                },
              ),
              const SizedBox(height: 12),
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
                hintText: 'Cari customer, amount, method...',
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
        title: const Text('Payment'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<PaymentBloc>().add(PaymentFetched());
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
                create: (context) => PaymentCreateBloc(),
                child: PaymentCreatePage(),
              ),
            ),
          ).then((result) {
            if (result == true) {
              context.read<PaymentBloc>().add(PaymentFetched());
            }
          });
        },
        child: const Icon(Icons.add),
        tooltip: 'Tambah Payment',
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterSection(),
          Expanded(
            child: BlocBuilder<PaymentBloc, PaymentState>(
              builder: (context, state) {
                if (state is PaymentInitial || state is PaymentLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is PaymentLoaded) {
                  final filteredPayments = _filterPayments(state.listPayment);

                  if (filteredPayments.isEmpty && state.listPayment.isNotEmpty) {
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

                  if (filteredPayments.isEmpty) {
                    return const Center(child: Text('Data masih kosong...'));
                  }

                  return Column(
                    children: [
                      if (_searchQuery.isNotEmpty || _selectedMethod != 'Semua')
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Menampilkan ${filteredPayments.length} dari ${state.listPayment.length} data',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredPayments.length,
                          itemBuilder: (context, index) {
                            final PaymentModel payment = filteredPayments[index];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: const Icon(Icons.payment, color: Colors.blue),
                                title: Text(
                                  payment.order?.customer?.name ?? '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Amount: ${payment.amount ?? '-'}',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    Text(
                                      'Method: ${payment.method ?? '-'}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    Text(
                                      'Paid On: ${payment.paidOn ?? '-'}', 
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
                                        create: (context) => PaymentCreateBloc(),
                                        child: PaymentUpdatePage(paymentModel: payment),
                                      ),
                                    ),
                                  ).then((result) {
                                    if (result == true) {
                                      context.read<PaymentBloc>().add(PaymentFetched());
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
                } else if (state is PaymentError) {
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
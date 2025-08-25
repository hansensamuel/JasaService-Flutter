class CustomerModel {
  final int? id;
  final String? name;
  final String? customerType;
  final String? email;
  final String? address;

  CustomerModel({
    required this.id,
    required this.name,
    required this.customerType,
    required this.email,
    required this.address,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
        id: json['id'],
        name: json['name'],
        customerType: json['customer_type'],
        email: json['email'],
        address: json['address']);
  }
}

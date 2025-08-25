class ServiceTypeModel {
  final int? id;
  final String? name;
  final String? category;
  final String? difficulty;
  final String? price;

  ServiceTypeModel({
    required this.id,
    required this.name,
    required this.category,
    required this.difficulty,
    required this.price,
  });

  factory ServiceTypeModel.fromJson(Map<String, dynamic> json) {
    return ServiceTypeModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      difficulty: json['difficulty'],
      price: json['price']);
  }
}

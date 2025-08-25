class TechnicianModel {
  final int? id;
  final String? user;
  final String? level;
  final String? specialization;

  TechnicianModel({
    required this.id,
    required this.user,
    required this.level,
    required this.specialization,
  });

  factory TechnicianModel.fromJson(Map<String, dynamic> json) {
    return TechnicianModel(
        id: json['id'],
        user: json['user'],
        level: json['level'],
        specialization: json['specialization']);
  }
}

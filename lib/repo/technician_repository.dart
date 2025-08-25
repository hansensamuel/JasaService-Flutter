import 'package:dio/dio.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/technician_model.dart';

class TechnicianRepository extends ApiClient {
  Future<List<TechnicianModel>> getTechnicians() async {
    try {
      final response = await dio.get(
        'technicians',
        options: Options(
          headers: {
            'Authorization': 'Token 5dc892fe438b051172757b462e136df52e01b9d1',
          },
        ),
      );
      List data = response.data;
      return data.map((e) => TechnicianModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Gagal mengambil data technician');
    }
  }
}
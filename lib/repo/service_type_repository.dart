import 'package:dio/dio.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/service_type_model.dart';

class ServiceTypeRepository extends ApiClient {
  Future<List<ServiceTypeModel>> getServiceTypes() async {
    try {
      final response = await dio.get(
        'service_types',
        options: Options(
          headers: {
            'Authorization': 'Token 5dc892fe438b051172757b462e136df52e01b9d1',
          },
        ),
      );
      List data = response.data;
      return data.map((e) => ServiceTypeModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Gagal mengambil data service type');
    }
  }
}
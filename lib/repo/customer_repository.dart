import 'package:dio/dio.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/customer_model.dart';

class CustomerRepository extends ApiClient {
  Future<List<CustomerModel>> getCustomers() async {
    try {
      final response = await dio.get(
        'customers',
        options: Options(
          headers: {
            'Authorization': 'Token 5dc892fe438b051172757b462e136df52e01b9d1',
          },
        ),
      );
      List data = response.data;
      return data.map((e) => CustomerModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Gagal mengambil data customer');
    }
  }
}
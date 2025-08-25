import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/service_device_model.dart';
import 'package:uas_flutter_ti4pa/param/service_device_param.dart';
import 'package:uas_flutter_ti4pa/response/service_device_create_response.dart';
import 'package:uas_flutter_ti4pa/response/service_device_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/service_device_update_response.dart';

class ServiceDeviceRepository extends ApiClient {
  Future<List<ServiceDeviceModel>> getServiceDevices({required String token})
  async {
    try {
      var response = await dio.get(
        'service_devices',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('ServiceDeviceModel GET ALL : ${response.data}');
      List list = response.data;
      List<ServiceDeviceModel> listServiceDevice =
          list.map((element) => ServiceDeviceModel.fromJson(element)).toList();
      return listServiceDevice;
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
  Future<ServiceDeviceCreateResponse> addServiceDevice({
    required ServiceDeviceParam param,
    required String token,
  }) async {
    try {
      var response = await dio.post(
        'service_devices',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('ServiceDeviceModel POST : ${response.data}');
      return ServiceDeviceCreateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
  Future<ServiceDeviceUpdateResponse> updateServiceDevice({
    required int id,
    required ServiceDeviceParam param,
    required String token,
  }) async {
    try {
      var response = await dio.put(
        'service_devices/$id',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('ServiceDeviceModel UPDATE : ${response.data}');
      return ServiceDeviceUpdateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<ServiceDeviceDeleteResponse> deleteServiceDevice({
    required int id,
    required String token,
  }) async {
    try {
      var response = await dio.delete(
        'service_devices/$id',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('ServiceDeviceModel DELETE : ${response.data}');
      return ServiceDeviceDeleteResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
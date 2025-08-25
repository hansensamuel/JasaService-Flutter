import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/order_model.dart';
import 'package:uas_flutter_ti4pa/param/order_param.dart';
import 'package:uas_flutter_ti4pa/response/order_create_response.dart';
import 'package:uas_flutter_ti4pa/response/order_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/order_update_response.dart';

class OrderRepository extends ApiClient {
  Future<List<OrderModel>> getOrders(
      {required String token}) async {
    try {
      var response = await dio.get(
        'orders',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('OrderModel GET ALL : ${response.data}');
      List list = response.data;
      List<OrderModel> listOrder =
      list.map((element) => OrderModel.fromJson(element)).toList();
      return listOrder;
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<OrderCreateResponse> addOrder({
    required OrderParam param,
    required String token,
  }) async {
    try {
      var response = await dio.post(
        'orders',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('OrderModel POST : ${response.data}');
      return OrderCreateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<OrderUpdateResponse> updateOrder({
    required int id,
    required OrderParam param,
    required String token,
  }) async {
    try {
      var response = await dio.put(
        'orders/$id',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('OrderModel UPDATE : ${response.data}');
      return OrderUpdateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<OrderDeleteResponse> deleteOrder({
    required int id,
    required String token,
  }) async {
    try {
      var response = await dio.delete(
        'orders/$id',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('OrderModel DELETE : ${response.data}');
      return OrderDeleteResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
          }
  }
}
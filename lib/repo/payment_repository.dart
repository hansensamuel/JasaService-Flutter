import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uas_flutter_ti4pa/core/api_client.dart';
import 'package:uas_flutter_ti4pa/models/payment_model.dart';
import 'package:uas_flutter_ti4pa/param/payment_param.dart';
import 'package:uas_flutter_ti4pa/response/payment_create_response.dart';
import 'package:uas_flutter_ti4pa/response/payment_delete_response.dart';
import 'package:uas_flutter_ti4pa/response/payment_update_response.dart';

class PaymentRepository extends ApiClient {
  Future<List<PaymentModel>> getPayments(
      {required String token}) async {
    try {
      var response = await dio.get(
        'payments',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('PaymentModel GET ALL : ${response.data}');
      List list = response.data;
      List<PaymentModel> listPayment =
      list.map((element) => PaymentModel.fromJson(element)).toList();
      return listPayment;
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<PaymentCreateResponse> addPayment({
    required PaymentParam param,
    required String token,
  }) async {
    try {
      var response = await dio.post(
        'payments',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('PaymentModel POST : ${response.data}');
      return PaymentCreateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<PaymentUpdateResponse> updatePayment({
    required int id,
    required PaymentParam param,
    required String token,
  }) async {
    try {
      var response = await dio.put(
        'payments/$id',
        data: param.toJson(),
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('PaymentModel UPDATE : ${response.data}');
      return PaymentUpdateResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<PaymentDeleteResponse> deletePayment({
    required int id,
    required String token,
  }) async {
    try {
      var response = await dio.delete(
        'payments/$id',
        options: Options(
          headers: {
            'Authorization': 'Token $token',
          },
        ),
      );
      debugPrint('PaymentModel DELETE : ${response.data}');
      return PaymentDeleteResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
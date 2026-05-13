import 'dart:convert';
import 'dart:io';
import 'package:atd/i18n/translated_widgets.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../utils/constants.dart';
import '../../../routine_feature/data/models/routine_details.dart';
import '../models/otp_details.dart';
import '../models/user_details.dart';

abstract class LoginRemoteDataSource {
  Future<OtpDetails>? getOtp({required UserDetails userDetails});

  Future<UserDetails>? putOtp({required UserDetails userDetails});

  Future<RoutineDetails?>? newApiImplementation({required String apiToken});
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final Dio dio;

  const LoginRemoteDataSourceImpl({required this.dio});

  @override
  Future<RoutineDetails>? newApiImplementation(
      {required String apiToken}) async {
    dio.options.headers[HttpHeaders.contentTypeHeader] = ContentType.json;
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = ContentType.json;
    final response = await dio.get(
      getRoutinesUrl,
      options: Options(validateStatus: (status) => true),
    );
    hideLoading();
    final responseMap = Map<String, dynamic>.from(response.data);
    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());
      if (responseMap['result'] != null) {
        final result = RoutineDetails.fromMap(responseMap['result']);
        debugPrint(result.toString());
        return result;
      } else {
        throw ServerException(
            message:
                '[${response.statusCode}] ${responseMap['message'].toString()}');
      }
    } else {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<OtpDetails>? getOtp({required UserDetails userDetails}) async {
    showLoading();
    dio.options.headers[HttpHeaders.contentTypeHeader] = 'application/json';
    dio.options.headers['Accept'] = 'application/json';

    debugPrint(json.encode(userDetails.toMap()));

    final response = await dio.post(
      getOtpUrl,
      data: json.encode(userDetails.toMap()),
    );

    final responseMap = Map<String, dynamic>.from(response.data);
    hideLoading();
    if (response.statusCode == 200) {
      Map<String, dynamic> map = (response.data);
      debugPrint(map.toString());
      final result = OtpDetails.fromMap(responseMap);
      debugPrint(response.data.toString());
      return result;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserDetails>? putOtp({required UserDetails userDetails}) async {
    showLoading("loading");
    dio.options.headers[HttpHeaders.contentTypeHeader] =
        Headers.formUrlEncodedContentType;
    dio.options.headers['Accept'] = 'application/json';
    final response = await dio.put(
      putOtpUrl,
      data: userDetails.toMap(),
      options: Options(
        followRedirects: false,
      ),
    );
    hideLoading();
    if (response.statusCode == 200 || response.statusCode == 422) {
      Map<String, dynamic> map = (response.data);
      debugPrint(map.toString());
      final result = map['result'];
      String apiToken = result['token'];
      return UserDetails(
        phoneNo: userDetails.phoneNo,
        vehicleRegNo: userDetails.vehicleRegNo,
        dateTime: DateTime.now(),
        apiToken: apiToken,
        otp: userDetails.otp,
      );
    } else {
      throw ServerException();
    }
  }
}

void showLoading([String? message]) {
  if (Get.isDialogOpen != true) {
    //log("Show loading called ...");
    Get.dialog(
      //barrierDismissible: false,
      Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                color: Colors.grey,
              ),
              // const SizedBox(height: 8),
              TranslatedText(
                message ?? 'Loading...',
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void hideLoading() {
  //log("Show loading dismissed ...");
  if (Get.isDialogOpen == true) {
    Get.back();
  }
}

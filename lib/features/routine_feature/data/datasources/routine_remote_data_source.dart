import 'dart:io';
import 'package:atd/features/login_feature/data/datasources/login_remote_data_source.dart';
import 'package:atd/features/login_feature/display/pages/login_screen.dart';
import 'package:atd/features/routine_feature/data/models/additonal_charge.dart';
import 'package:atd/features/routine_feature/data/models/routine_details.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../utils/constants.dart';
import '../models/routine.dart';

abstract class RoutineRemoteDataSource {
  Future<bool>? setRoutines({required RoutineDetails? routines});
  Future<String>? postStartRoutine(
      {required Routine routine, required String apiToken});
  Future<String>? postEndRoutine(
      {required Routine routine, required String apiToken});
  Future<String>? postRefillReport(
      {required Routine routine, required String apiToken});
  Future<String>? postDeliveryReport(
      {required Routine routine, required String apiToken});

  Future<RoutineDetails?>? getRoutines({required String apiToken});
  Future<List<AdditionCharge>>? getBill(
      {required String apiToken, required Routine routine});
}

class RoutineRemoteDataSourceImpl implements RoutineRemoteDataSource {
  final Dio dio;

  RoutineRemoteDataSourceImpl({required this.dio});

  @override
  Future<RoutineDetails>? getRoutines({required String apiToken}) async {
    showLoading();
    dio.options.headers[HttpHeaders.contentTypeHeader] = ContentType.json;
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = ContentType.json;
    final response = await dio.get(
      getRoutinesUrl,
      options: Options(validateStatus: (status) => true),
    );
    hideLoading();
    final responseMap = Map<String, dynamic>.from(response.data);
    debugPrint(responseMap.toString());

    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());
      if (responseMap['result'] != null) {
        final result = RoutineDetails.fromMap(responseMap['result']);
        debugPrint(result.toString());
        return result;
      }
      else {
        throw ServerException(
            message:
                '[${response.statusCode}] ${responseMap['message'].toString()}');
      }
    } else
    //   if(response.statusCode == 401){
    //   Get.to(LoginScreen());
    // }
      {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<bool>? setRoutines({required RoutineDetails? routines}) async {
    final response = await dio.put(
      "http://www.atd.com/api/setDispenserReports",
      queryParameters: {
        "apiKey": "If needed",
      },
      data: null,
    );
    if (response.statusCode == 200) {
      return Future.value(true);
    } else {
      final responseMap = Map<String, dynamic>.from(response.data);
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<String>? postStartRoutine(
      {required Routine routine, required String apiToken}) async {
    dio.options.headers[HttpHeaders.contentTypeHeader] = 'application/json';
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = 'application/json';
    final response = await dio.post(
      postStartRoutineUrl,
      options: Options(validateStatus: (status) => true),
      data: routine.toStartTripMap(),
    );

    final responseMap = Map<String, dynamic>.from(response.data);

    debugPrint(responseMap.toString());

    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());

      return responseMap['message'];
    } else {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<String>? postDeliveryReport(
      {required Routine routine, required String apiToken}) async {
    showLoading("loading");
    debugPrint(routine.toDeliveryMap().toString());
//new code
    final requestData = Map<String, dynamic>.from(routine.toDeliveryMap());

    // ✅ Confirm it's there
    debugPrint("dispense_quantity in request: ${requestData['dispense_quantity']}");
    ///new code
    String date = routine.toDeliveryMap()['arrived_date_time'];
    debugPrint(date);
    dio.options.headers[HttpHeaders.contentTypeHeader] = 'application/json';
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = 'application/json';
    final response = await dio.post(
      postDeliveryReportUrl,
      options: Options(
        validateStatus: (status) => true,
      ),
      data: routine.toDeliveryMap(),
    );

    final responseMap = Map<String, dynamic>.from(response.data);

    debugPrint(responseMap.toString());
    debugPrint(response.statusCode.toString());

    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());
      return responseMap['message'];
    } else {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<String>? postEndRoutine(
      {required Routine routine, required String apiToken}) async {
    debugPrint(routine.toEndTripMap().toString());
    dio.options.headers[HttpHeaders.contentTypeHeader] = 'application/json';
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = 'application/json';
    final response = await dio.post(
      postEndRoutineUrl,
      options: Options(validateStatus: (status) => true),
      data: routine.toEndTripMap(),
    );
    print('${routine.toEndTripMap()}');

    final responseMap = Map<String, dynamic>.from(response.data);

    debugPrint(responseMap.toString());

    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());

      return responseMap['message'];
    } else {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<String>? postRefillReport(
      {required Routine routine, required String apiToken}) async {
    debugPrint(routine.toRefillMap().toString());
    dio.options.headers[HttpHeaders.contentTypeHeader] = 'application/json';
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = 'application/json';
    final response = await dio.post(
      postRefillReportUrl,
      options: Options(validateStatus: (status) => true),
      data: routine.toRefillMap(),
    );

    final responseMap = Map<String, dynamic>.from(response.data);

    debugPrint(responseMap.toString());

    if (response.statusCode == 200) {
      debugPrint(responseMap.toString());
      return responseMap['message'];
    } else {
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }

  @override
  Future<List<AdditionCharge>>? getBill(
      {required String apiToken, required Routine routine}) async {
    dio.options.headers[HttpHeaders.contentTypeHeader] = ContentType.json;
    dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $apiToken';
    dio.options.headers['Accept'] = ContentType.json;
    debugPrint(routine.toBillMap().toString());
    final response = await dio.get(
      getBillUrl,
      queryParameters: routine.toBillMap(),
      options: Options(validateStatus: (status) => true),
    );
    debugPrint(response.toString());
    if (response.statusCode == 200) {
      final responseMap = List<Map<String, dynamic>>.from(response.data);
      final List<AdditionCharge> additionalChargesList =
          List<Map<String, dynamic>>.from(responseMap)
              .map((e) => AdditionCharge.fromMap(e))
              .toList();
      return additionalChargesList;
    } else {
      final responseMap = Map<String, dynamic>.from(response.data);
      throw ServerException(
          message:
              '[${response.statusCode}] ${responseMap['message'].toString()}');
    }
  }
}

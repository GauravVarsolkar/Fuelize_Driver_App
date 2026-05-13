//
//
// import 'package:data_connection_checker_tv/data_connection_checker.dart';
// import 'package:dio/dio.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// import '../../../core/connection/network_info.dart';
// import '../../../core/database/database_helper.dart';
// import '../../login_feature/data/datasources/login_local_data_source.dart';
// import '../../login_feature/data/datasources/login_remote_data_source.dart';
// import '../../login_feature/data/repository/login_repository_impl.dart';
// import '../new_api_implementation.dart';
//
//
//
//
// class NewApiImplementationController extends GetxController{
//
//  final paymentDetails = Rx<NewapiImplementation?>(null);
//  final LoginRemoteDataSource? loginRemoteDataSource;
//
//  NewApiImplementationController({this.loginRemoteDataSource});
//
//   Future<void> invoice(String api) async {
//
//  try{
//
//   final result = await loginRemoteDataSource?.newApiImplementation(apiToken: api);
//   paymentDetails.value = result;
//   print('resultget: $result');
//
//
//  }catch (e) {
//
//   print("Error fetching data: $e");
//  }
//
//
// }
//
//
//
//
//
//  }
//

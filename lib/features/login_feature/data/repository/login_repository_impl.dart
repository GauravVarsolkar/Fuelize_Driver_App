import 'dart:convert';

import 'package:atd/core/errors/failures.dart';
import 'package:atd/features/login_feature/data/datasources/login_local_data_source.dart';
import 'package:atd/features/login_feature/data/datasources/login_remote_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import '../../../../core/connection/network_info.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../i18n/language_memory.dart';
import '../../../../i18n/remote_translation_service.dart';
import '../../../routine_feature/data/models/routine_details.dart';
import '../../domain/repository/login_repository.dart';
import '../models/otp_details.dart';
import '../models/user_details.dart';


class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;
  final LoginLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });
// in LoginRepositoryImpl

  Future<String> _noInternetMsg() async {
    // Normalize both variants used across the codebase
    // Try without "!" first, then with "!".
    final t1 = await _tr('No internet connection');
    if (t1 != 'No internet connection') return t1;

    final t2 = await _tr('No internet connection !');
    return t2;
  }

  // ---- tiny helpers --------------------------------------------------------

  Future<String> _tr(String text, {String source = 'en'}) async {
    final tgt = LanguageMemory.current;
    if (text.trim().isEmpty || tgt == source) return text;
    try {
      return await RemoteTranslator.instance.translateOne(text, tgt, source: source);
    } catch (_) {
      return text; // safe fallback
    }
  }

  /// pulls a human message out of various backend shapes (Map/String/array)
  String _extractServerMessage(dynamic data) {
    if (data == null) return 'Server error';

    // If String, try JSON first, else return as-is
    if (data is String) {
      try {
        final parsed = json.decode(data);
        return _extractServerMessage(parsed);
      } catch (_) {
        return data;
      }
    }

    if (data is Map) {
      // common keys
      for (final k in const ['message', 'error', 'error_message', 'detail', 'title']) {
        final v = data[k];
        if (v is String && v.trim().isNotEmpty) return v;
      }

      // Laravel-like field errors: {'errors': {'field': ['msg']}}
      final errs = data['errors'];
      if (errs is Map && errs.isNotEmpty) {
        final firstVal = errs.values.first;
        if (firstVal is List && firstVal.isNotEmpty) return firstVal.first.toString();
        return firstVal.toString();
      }

      // Some APIs: errors: ['msg1','msg2']
      if (errs is List && errs.isNotEmpty) {
        return errs.first.toString();
      }

      // Fallback
      return data.toString();
    }

    if (data is List && data.isNotEmpty) {
      return data.first.toString();
    }

    return data.toString();
  }

  // -------------------------------------------------------------------------

  @override
  Future<Either<Failure, RoutineDetails>>? getRoutineData({required String apiToken}) async {
    if (await networkInfo.isConnected!) {
      try {
        final routineData = await remoteDataSource.newApiImplementation(apiToken: apiToken);
        return Right(routineData!);
      } on ServerException catch (error) {
        return Left(ServerFailure(errorMessage: await _tr(error.message.toString())));
      }
    } else {
      return Left(
       // NetworkConnectionFailure(errorMessage: await _tr("No internet connection")),
        NetworkConnectionFailure(errorMessage: await _noInternetMsg()),
      );
    }
  }

  @override
  Future<Either<Failure, OtpDetails?>>? getOtp({required UserDetails userDetails}) async {
    if (await networkInfo.isConnected!) {
      try {
        final response = await remoteDataSource.getOtp(userDetails: userDetails);
        return Right(response);
      } on DioError catch (errorMessage) {
        hideLoading();
        debugPrint(errorMessage.response.toString());
        final raw = _extractServerMessage(errorMessage.response?.data ?? errorMessage.response?.toString());
        return Left(ServerFailure(errorMessage: await _tr(raw)));
      } on ServerException catch (errorMessage) {
        return Left(ServerFailure(errorMessage: await _tr(errorMessage.toString())));
      }
    } else {
      return Left(
       // NetworkConnectionFailure(errorMessage: await _tr('No internet connection !')),
        NetworkConnectionFailure(errorMessage: await _noInternetMsg()),
      );
    }
  }

  Future<Either<Failure, bool>>? logout({required UserDetails userDetails}) async {
    try {
      await localDataSource.setUserDetails(userDetails: null);
      return const Right(true);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: await _tr(errorMessage.toString())));
    }
  }

  @override
  Future<Either<Failure, UserDetails?>>? putOtp({required UserDetails userDetails}) async {
    if (await networkInfo.isConnected!) {
      try {
        final response = await remoteDataSource.putOtp(userDetails: userDetails);
        return Right(response);
      } on DioError catch (errorMessage) {
        hideLoading();
        debugPrint(errorMessage.response.toString());
        final raw = _extractServerMessage(errorMessage.response?.data ?? errorMessage.response?.toString());
        return Left(ServerFailure(errorMessage: await _tr(raw)));
      } on ServerException catch (errorMessage) {
        return Left(ServerFailure(errorMessage: await _tr(errorMessage.toString())));
      }
    } else {
      return Left(
        NetworkConnectionFailure(errorMessage: await _noInternetMsg()),
       // NetworkConnectionFailure(errorMessage: await _tr('No internet connection !')),
      );
    }
  }

  @override
  Future<Either<Failure, UserDetails?>>? getLocalUserDetails() async {
    try {
      final response = await localDataSource.getUserDetails();
      return Right(response);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: await _tr(errorMessage.toString())));
    }
  }

  @override
  Future<Either<Failure, void>>? setLocalUserDetails({required UserDetails? userDetails}) async {
    try {
      await localDataSource.setUserDetails(userDetails: userDetails);
      return const Right(null);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: await _tr(errorMessage.toString())));
    }
  }
}

/*
class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;
  final LoginLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, RoutineDetails>>? getRoutineData(
      {required String apiToken}) async {
    if (await networkInfo.isConnected!) {
      try {
        final routineData =
            await remoteDataSource.newApiImplementation(apiToken: apiToken);
        return Right(routineData!);
      } on ServerException catch (error) {
        return Left(ServerFailure(errorMessage: error.message.toString()));
      }
    } else {
      return Left(
          NetworkConnectionFailure(errorMessage: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, OtpDetails?>>? getOtp(
      {required UserDetails userDetails}) async {
    if (await networkInfo.isConnected!) {
      try {
        final response =
            await remoteDataSource.getOtp(userDetails: userDetails);
        if (response != null) {
          //details are valid
          return Right(response);
        } else {
          //details are invalid
          return Right(response);
        }
      } on DioError catch (errorMessage) {
        hideLoading();
        debugPrint(errorMessage.response.toString());
        return Left(ServerFailure(
            errorMessage:
                json.decode(errorMessage.response.toString())['message']));
      } on ServerException catch (errorMessage) {
        return Left(ServerFailure(errorMessage: errorMessage.toString()));
      }
    } else {
      return Left(
          NetworkConnectionFailure(errorMessage: 'No internet connection !'));
    }
  }

  Future<Either<Failure, bool>>? logout(
      {required UserDetails userDetails}) async {
    try {
      await localDataSource.setUserDetails(userDetails: null);
      return const Right(true);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: errorMessage.toString()));
    }
  }

  @override
  Future<Either<Failure, UserDetails?>>? putOtp(
      {required UserDetails userDetails}) async {
    if (await networkInfo.isConnected!) {
      try {
        final response =
            await remoteDataSource.putOtp(userDetails: userDetails);
        if (response != null) {
          //details are valid
          return Right(response);
        } else {
          //details are invalid
          return Right(response);
        }
      } on DioError catch (errorMessage) {
        hideLoading();
        debugPrint(errorMessage.response.toString());
        return Left(ServerFailure(
            errorMessage:
                json.decode(errorMessage.response.toString())['message']));
      } on ServerException catch (errorMessage) {
        return Left(ServerFailure(errorMessage: errorMessage.toString()));
      }
    } else {
      return Left(
          NetworkConnectionFailure(errorMessage: 'No internet connection !'));
    }
  }

  @override
  Future<Either<Failure, UserDetails?>>? getLocalUserDetails() async {
    try {
      final response = await localDataSource.getUserDetails();
      return Right(response);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: errorMessage.toString()));
    }
  }

  @override
  Future<Either<Failure, void>>? setLocalUserDetails(
      {required UserDetails? userDetails}) async {
    try {
      await localDataSource.setUserDetails(userDetails: userDetails);
      return const Right(null);
    } on DatabaseException catch (errorMessage) {
      return Left(DatabaseFailure(errorMessage: errorMessage.toString()));
    }
  }
}*/

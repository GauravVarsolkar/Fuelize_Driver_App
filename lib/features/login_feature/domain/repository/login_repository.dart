import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../routine_feature/data/models/routine_details.dart';
import '../../data/models/otp_details.dart';
import '../../data/models/user_details.dart';

abstract class LoginRepository {
  Future<Either<Failure, OtpDetails?>>? getOtp({
    required UserDetails userDetails,
  });

  Future<Either<Failure, UserDetails?>>? putOtp({
    required UserDetails userDetails,
  });

  Future<Either<Failure, UserDetails?>>? getLocalUserDetails();

  Future<Either<Failure, RoutineDetails?>>? getRoutineData(
      {required String apiToken});

  Future<Either<Failure, void>>? setLocalUserDetails(
      {required UserDetails? userDetails});
}

import 'package:atd/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

import '../../../routine_feature/data/models/routine_details.dart';
import '../repository/login_repository.dart';

class RoutineData {
  final LoginRepository repository;

  RoutineData({required this.repository});

  Future<Either<Failure, RoutineDetails?>?> call(
      {required String apiToken}) async {
    return await repository.getRoutineData(apiToken: apiToken);
  }
}

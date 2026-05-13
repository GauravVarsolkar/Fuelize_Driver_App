abstract class Failure {
  final String? errorMessage;

  Failure({required this.errorMessage});
}

class ServerFailure extends Failure {
  ServerFailure({required String? errorMessage})
      : super (errorMessage: errorMessage);
}

class SucessMessage extends Failure {
  SucessMessage({required String? message})
      : super (errorMessage: message);
}


class DatabaseFailure extends Failure {
  DatabaseFailure({required String? errorMessage})
      : super (errorMessage: errorMessage);
}

class NetworkConnectionFailure extends Failure{
  NetworkConnectionFailure({required super.errorMessage});
}
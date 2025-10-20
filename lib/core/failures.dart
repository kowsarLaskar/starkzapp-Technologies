import 'package:equatable/equatable.dart';

// Failures are used to represent errors in a clean way in the domain layer.
abstract class Failure extends Equatable {
  const Failure([List properties = const <dynamic>[]]);

  @override
  List<Object> get props => [];
}

// General failures
class ServerFailure extends Failure {}

class NetworkFailure extends Failure {}

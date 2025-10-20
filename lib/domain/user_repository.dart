import 'package:dartz/dartz.dart';
import 'package:profile_explorer/core/failures.dart';
import 'package:profile_explorer/domain/user_entity.dart';

// This is the contract that the Data layer will implement.
// The Domain layer only knows about this abstract class, not the concrete implementation.
abstract class UserRepository {
  // We use Either to handle success (Right) and failure (Left) gracefully.
  // This avoids try-catch blocks in the presentation layer.
  Future<Either<Failure, List<UserEntity>>> getUsers();
}

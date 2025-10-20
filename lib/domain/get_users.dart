import 'package:dartz/dartz.dart';
import 'package:profile_explorer/core/failures.dart';
import 'package:profile_explorer/domain/user_entity.dart';
import 'package:profile_explorer/domain/user_repository.dart';

// A use case should have a single responsibility. This one gets users.
class GetUsers {
  final UserRepository repository;

  GetUsers(this.repository);

  // By creating a 'call' method, we can execute this use case like a function.
  // e.g., getUsers() instead of getUsers.execute()
  Future<Either<Failure, List<UserEntity>>> call() async {
    return await repository.getUsers();
  }
}

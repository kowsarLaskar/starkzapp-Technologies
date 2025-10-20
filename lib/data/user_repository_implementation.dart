import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:profile_explorer/core/exceptions.dart';
import 'package:profile_explorer/core/failures.dart';
import 'package:profile_explorer/data/user_model.dart';
import 'package:profile_explorer/data/user_remote_data_source.dart';
import 'package:profile_explorer/domain/user_entity.dart';
import 'package:profile_explorer/domain/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<UserEntity>>> getUsers() async {
    try {
      // Explicitly typing the result from the data source.
      final List<UserModel> remoteUsers = await remoteDataSource.getUsers();

      // Because UserModel extends UserEntity, List<UserModel> is a valid subtype
      // of List<UserEntity>. This return is correct.
      return Right(remoteUsers);
    } on ServerException {
      return Left(ServerFailure());
    } on SocketException {
      return Left(NetworkFailure());
    }
  }
}

import 'dart:convert';
import 'package:profile_explorer/core/exceptions.dart';
import 'package:http/http.dart' as http;
import 'package:profile_explorer/data/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final http.Client client;
  final String _apiUrl = 'https://randomuser.me/api/?results=20';

  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await client.get(Uri.parse(_apiUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
}

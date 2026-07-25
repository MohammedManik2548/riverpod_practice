import 'package:riverpod_test/features/users/data/models/user_model.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> fetchUsers();
  Future<UserModel> fetchUserDetails(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio _dio;
  UserRemoteDataSourceImpl(this._dio);

  @override
  Future<UserModel> fetchUserDetails(int id) async {
    final response = await _dio.get('${ApiConstants.users}/$id');
    if (response.statusCode == 200) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw Exception('Network Server Error: ${response.statusCode}');
  }

  @override
  Future<List<UserModel>> fetchUsers() async {
    final response = await _dio.get(ApiConstants.users);
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => UserModel.fromJson(json)).toList();
    }

    throw Exception('Network Server Error: ${response.statusCode}');
  }
}

import 'package:riverpod_test/features/users/data/datasources/user_local_data_source.dart';
import 'package:riverpod_test/features/users/data/datasources/user_remote_data_source.dart';
import 'package:riverpod_test/features/users/domain/entities/user_entity.dart';
import 'package:riverpod_test/features/users/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity> getUserDetails(int id) async {
    return await remoteDataSource.fetchUserDetails(id);
  }

  @override
  Future<List<UserEntity>> getUsers() async {
    final cachedUsers = await localDataSource.getLastCachedUsers();
    try {
      final remoteUsers = await remoteDataSource.fetchUsers();
      await localDataSource.cacheUsers(remoteUsers);
      return remoteUsers;
    } catch (_) {
      if (cachedUsers != null) return cachedUsers;
      rethrow;
    }
  }
}

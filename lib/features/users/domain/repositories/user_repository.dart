import 'package:riverpod_test/features/users/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<List<UserEntity>> getUsers();
  Future<UserEntity> getUserDetails(int id);
}

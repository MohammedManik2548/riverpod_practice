import 'package:riverpod_annotation/riverpod_annotation.dart';
// Changed from '../../../../' to '../../../'
import '../../../../core/network/dio_provider.dart';
import '../../../../core/storage/shared_prefs_provider.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_data_source.dart';
import '../datasources/user_remote_data_source.dart';
import '../repositories/user_repository_impl.dart';

part 'repository_providers.g.dart';

@riverpod
UserRemoteDataSource userRemoteDataSource(UserRemoteDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return UserRemoteDataSourceImpl(dio);
}

@riverpod
UserLocalDataSource userLocalDataSource(UserLocalDataSourceRef ref) {
  final prefs = ref.watch(sharePreferencesProvider);
  return UserLocalDataSourceImpl(prefs);
}

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return UserRepositoryImpl(
    remoteDataSource: ref.watch(userRemoteDataSourceProvider),
    localDataSource: ref.watch(userLocalDataSourceProvider),
  );
}
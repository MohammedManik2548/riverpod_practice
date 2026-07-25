import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/providers/repository_providers.dart';
import '../../domain/entities/user_entity.dart';

part 'user_cache_provider.g.dart';

@riverpod
class UserCache extends _$UserCache {
  @override
  Future<List<UserEntity>> build() async {
    final repo = ref.watch(userRepositoryProvider);
    return await repo.getUsers();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepositoryProvider);
      return await repo.getUsers();
    });
  }
}

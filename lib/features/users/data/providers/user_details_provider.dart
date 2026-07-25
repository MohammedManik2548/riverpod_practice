import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/providers/repository_providers.dart';
import '../../domain/entities/user_entity.dart';

// Change this from 'user_detail_provider.g.dart' to plural:
part 'user_details_provider.g.dart';

@riverpod
Future<UserEntity> fetchUserDetails(Ref ref, int id) async {
  final repo = ref.watch(userRepositoryProvider);
  return await repo.getUserDetails(id);
}

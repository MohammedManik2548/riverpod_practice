import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

abstract class UserLocalDataSource{
  Future<List<UserModel>?> getLastCachedUsers();
  Future<void> cacheUsers(List<UserModel> usersToCache);
}

class UserLocalDataSourceImpl implements UserLocalDataSource{
  final SharedPreferences _sharedPreferences;
  static const _cacheKey = 'CACHED_USER_LIST';

  UserLocalDataSourceImpl(this._sharedPreferences);

  @override
  Future<void> cacheUsers(List<UserModel> usersToCache) async {
    final JsonString = jsonEncode(usersToCache.map((user)=> user.toJson()).toList());
    await _sharedPreferences.setString(_cacheKey, JsonString);

    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>?> getLastCachedUsers() async {
    final jsonString = _sharedPreferences.getString(_cacheKey);
    if(jsonString != null){
      final List<dynamic> decoded = jsonDecode(jsonString);
      return decoded.map((json)=> UserModel.fromJson(json)).toList();
    }
    return null;
  }

}
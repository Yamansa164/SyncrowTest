import 'package:test/featuers/search/data/models/user_detials_model.dart';

abstract class GlobalSession {
  Future<void> saveUsersToCache(String name, List<UserDetailsModel> users);

  Future<List<UserDetailsModel>?> getUsersFromCache(String name);

  void clear();
}

import 'package:test/featuers/search/data/models/user_detials_model.dart';
import 'package:test/featuers/search/data/models/users_model.dart';

abstract class SearchRepository {
  Future<UsersModel> searchUsers({required String name});
  Future<UserDetailsModel> getUserDetails({required String name});
  //
}

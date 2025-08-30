import 'package:injectable/injectable.dart';
import 'package:test/core/api/handle_exception.dart';
import 'package:test/featuers/search/data/datasource/search_datasource.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';
import 'package:test/featuers/search/data/models/users_model.dart';
import 'package:test/featuers/search/domain/repository/search_repository.dart';

@LazySingleton(as: SearchRepository)
class SearchRepositoryImp with BaseHandleApi implements SearchRepository {
  final SearchDataResource searchDataResource;
  SearchRepositoryImp(this.searchDataResource);

  @override
  Future<UserDetailsModel> getUserDetails({required String name}) async {
    try {
      return await searchDataResource.getUserDetails(name: name);
    } catch (e) {
      handleError(e);
      rethrow; 
    }
  }

  @override
  Future<UsersModel> searchUsers({required String name}) async {
    try {
      return await searchDataResource.searchUsers(name: name);
    } catch (e) {
      handleError(e);
      rethrow;
    }
  }
}
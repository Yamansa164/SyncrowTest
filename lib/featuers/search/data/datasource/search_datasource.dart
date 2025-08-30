import 'package:dio/dio.dart';

import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';
import 'package:test/core/api/constants_paths.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';
import 'package:test/featuers/search/data/models/users_model.dart';

part 'search_datasource.g.dart';

@RestApi(baseUrl: APiPath.baseUrl)
abstract class SearchDataResource {
  factory SearchDataResource(Dio dio, {String baseUrl}) = _SearchDataResource;

  @GET('${APiPath.search}/${APiPath.users}')
  Future<UsersModel> searchUsers({
    @Query('q') required String name,
      @Query('per_page') int perPage = 10
  });

  @GET('${APiPath.users}/{name}')
  Future<UserDetailsModel> getUserDetails({@Path("name") required String name});
}

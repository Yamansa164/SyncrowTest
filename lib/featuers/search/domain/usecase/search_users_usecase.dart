
import 'package:injectable/injectable.dart';
import 'package:test/featuers/search/data/models/users_model.dart';
import 'package:test/featuers/search/domain/repository/search_repository.dart';

@lazySingleton
class SearchUsersUseCase {
  final SearchRepository homeRepository;

  SearchUsersUseCase(this.homeRepository);

  Future<UsersModel> call({required String name}) async {
    return await homeRepository.searchUsers(name: name);
  }
}

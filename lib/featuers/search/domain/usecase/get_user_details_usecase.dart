import 'package:injectable/injectable.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';
import 'package:test/featuers/search/domain/repository/search_repository.dart';

@lazySingleton
class GetUserDetailsUseCase {
  final SearchRepository homeRepository;

  GetUserDetailsUseCase(this.homeRepository);

  Future<UserDetailsModel> call({required String name}) async {
    return await homeRepository.getUserDetails(name: name);
  }
}

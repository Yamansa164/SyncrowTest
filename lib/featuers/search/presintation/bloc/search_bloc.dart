import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:injectable/injectable.dart';
import 'package:test/core/dependency_injection/injection_container.dart';
import 'package:test/core/session_management/session.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';
import 'package:test/featuers/search/data/models/users_model.dart';
import 'package:test/featuers/search/domain/usecase/get_user_details_usecase.dart';
import 'package:test/featuers/search/domain/usecase/search_users_usecase.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

@injectable
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchUsersUseCase searchUsersUseCase;
  final GetUserDetailsUseCase getUserDetailsUseCase;

  SearchBloc({
    required this.searchUsersUseCase,
    required this.getUserDetailsUseCase,
  }) : super(const Data()) {
    on<SearchEvent>((event, emit) async {
      await event.when(
        searchUsers: (String name) async {
          if (state is Data) {
            try {
              emit((state as Data).copyWith(loading: true));

              final cachedUsers = await getIt
                  .get<GlobalSession>()
                  .getUsersFromCache(name);
              if (cachedUsers != null) {
                emit(
                  (state as Data).copyWith(loading: false, users: cachedUsers),
                );
                return;
              }
              final users = await searchUsersUseCase(name: name);
              
              

              final List<UserDetailsModel> sortedUser = [];

              for (UserData u in (users.items ?? [])) {
                final detail = await getUserDetailsUseCase(name: u.login ?? '');
                sortedUser.add(detail);
              }
              sortedUser.sort((a, b) {
                final aRepos = (a.publicRepos ?? 0) >= 50;
                final bRepos = (b.publicRepos ?? 0) >= 50;
                if (aRepos != bRepos) return aRepos ? -1 : 1;

                final aActive =
                    a.updatedAt != null &&
                    DateTime.parse(a.updatedAt!).isAfter(
                      DateTime.now().subtract(const Duration(days: 180)),
                    );
                final bActive =
                    b.updatedAt != null &&
                    DateTime.parse(b.updatedAt!).isAfter(
                      DateTime.now().subtract(const Duration(days: 180)),
                    );
                if (aActive != bActive) return aActive ? -1 : 1;

                return 0;
              });
              await getIt.get<GlobalSession>().saveUsersToCache(
                name,
                sortedUser,
              );

              emit((state as Data).copyWith(loading: false, users: sortedUser));
            } catch (e) {
              emit((state as Data).copyWith(loading: false));
            } finally {
              emit((state as Data).copyWith(loading: false));
            }
          }
        },
        selectUser: (int index) {
          final data = state as Data;
          emit((state as Data).copyWith(userDetailsModel: data.users?[index]));
        },
        clearList: () {
          emit((state as Data).copyWith(loading: false, users: null));
        },
      );
    });
  }
}

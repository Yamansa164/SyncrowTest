part of 'search_bloc.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.searchUsers({required String name}) = _SearchUsers;

  const factory SearchEvent.selectUser({required int index}) = _SelectUser;

  const factory SearchEvent.clearList() = _ClearList;
}

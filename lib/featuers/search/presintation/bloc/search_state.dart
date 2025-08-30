part of 'search_bloc.dart';

@freezed
class SearchState with _$SearchState {
  const factory SearchState.data({
    bool? loading,
    bool? operationSuccess,
    bool? operationFaield,
    List<UserDetailsModel>? users,
    UserDetailsModel? userDetailsModel,
  }) = Data;
}

import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_detials_model.freezed.dart';
part 'user_detials_model.g.dart';

@freezed
class UserDetailsModel with _$UserDetailsModel {
  const factory UserDetailsModel({
    String? login,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'html_url') String? htmlUrl,
    String? name,

    @JsonKey(name: 'public_repos') int? publicRepos,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _UserDetailsModel;
  factory UserDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$UserDetailsModelFromJson(json);
}

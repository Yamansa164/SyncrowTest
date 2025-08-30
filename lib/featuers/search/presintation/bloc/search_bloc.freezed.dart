// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SearchEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name) searchUsers,
    required TResult Function(int index) selectUser,
    required TResult Function() clearList,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name)? searchUsers,
    TResult? Function(int index)? selectUser,
    TResult? Function()? clearList,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name)? searchUsers,
    TResult Function(int index)? selectUser,
    TResult Function()? clearList,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SearchUsers value) searchUsers,
    required TResult Function(_SelectUser value) selectUser,
    required TResult Function(_ClearList value) clearList,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SearchUsers value)? searchUsers,
    TResult? Function(_SelectUser value)? selectUser,
    TResult? Function(_ClearList value)? clearList,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SearchUsers value)? searchUsers,
    TResult Function(_SelectUser value)? selectUser,
    TResult Function(_ClearList value)? clearList,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchEventCopyWith<$Res> {
  factory $SearchEventCopyWith(
          SearchEvent value, $Res Function(SearchEvent) then) =
      _$SearchEventCopyWithImpl<$Res, SearchEvent>;
}

/// @nodoc
class _$SearchEventCopyWithImpl<$Res, $Val extends SearchEvent>
    implements $SearchEventCopyWith<$Res> {
  _$SearchEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SearchUsersImplCopyWith<$Res> {
  factory _$$SearchUsersImplCopyWith(
          _$SearchUsersImpl value, $Res Function(_$SearchUsersImpl) then) =
      __$$SearchUsersImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$SearchUsersImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SearchUsersImpl>
    implements _$$SearchUsersImplCopyWith<$Res> {
  __$$SearchUsersImplCopyWithImpl(
      _$SearchUsersImpl _value, $Res Function(_$SearchUsersImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$SearchUsersImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchUsersImpl implements _SearchUsers {
  const _$SearchUsersImpl({required this.name});

  @override
  final String name;

  @override
  String toString() {
    return 'SearchEvent.searchUsers(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchUsersImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchUsersImplCopyWith<_$SearchUsersImpl> get copyWith =>
      __$$SearchUsersImplCopyWithImpl<_$SearchUsersImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name) searchUsers,
    required TResult Function(int index) selectUser,
    required TResult Function() clearList,
  }) {
    return searchUsers(name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name)? searchUsers,
    TResult? Function(int index)? selectUser,
    TResult? Function()? clearList,
  }) {
    return searchUsers?.call(name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name)? searchUsers,
    TResult Function(int index)? selectUser,
    TResult Function()? clearList,
    required TResult orElse(),
  }) {
    if (searchUsers != null) {
      return searchUsers(name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SearchUsers value) searchUsers,
    required TResult Function(_SelectUser value) selectUser,
    required TResult Function(_ClearList value) clearList,
  }) {
    return searchUsers(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SearchUsers value)? searchUsers,
    TResult? Function(_SelectUser value)? selectUser,
    TResult? Function(_ClearList value)? clearList,
  }) {
    return searchUsers?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SearchUsers value)? searchUsers,
    TResult Function(_SelectUser value)? selectUser,
    TResult Function(_ClearList value)? clearList,
    required TResult orElse(),
  }) {
    if (searchUsers != null) {
      return searchUsers(this);
    }
    return orElse();
  }
}

abstract class _SearchUsers implements SearchEvent {
  const factory _SearchUsers({required final String name}) = _$SearchUsersImpl;

  String get name;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchUsersImplCopyWith<_$SearchUsersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectUserImplCopyWith<$Res> {
  factory _$$SelectUserImplCopyWith(
          _$SelectUserImpl value, $Res Function(_$SelectUserImpl) then) =
      __$$SelectUserImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$SelectUserImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SelectUserImpl>
    implements _$$SelectUserImplCopyWith<$Res> {
  __$$SelectUserImplCopyWithImpl(
      _$SelectUserImpl _value, $Res Function(_$SelectUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
  }) {
    return _then(_$SelectUserImpl(
      index: null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SelectUserImpl implements _SelectUser {
  const _$SelectUserImpl({required this.index});

  @override
  final int index;

  @override
  String toString() {
    return 'SearchEvent.selectUser(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectUserImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectUserImplCopyWith<_$SelectUserImpl> get copyWith =>
      __$$SelectUserImplCopyWithImpl<_$SelectUserImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name) searchUsers,
    required TResult Function(int index) selectUser,
    required TResult Function() clearList,
  }) {
    return selectUser(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name)? searchUsers,
    TResult? Function(int index)? selectUser,
    TResult? Function()? clearList,
  }) {
    return selectUser?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name)? searchUsers,
    TResult Function(int index)? selectUser,
    TResult Function()? clearList,
    required TResult orElse(),
  }) {
    if (selectUser != null) {
      return selectUser(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SearchUsers value) searchUsers,
    required TResult Function(_SelectUser value) selectUser,
    required TResult Function(_ClearList value) clearList,
  }) {
    return selectUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SearchUsers value)? searchUsers,
    TResult? Function(_SelectUser value)? selectUser,
    TResult? Function(_ClearList value)? clearList,
  }) {
    return selectUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SearchUsers value)? searchUsers,
    TResult Function(_SelectUser value)? selectUser,
    TResult Function(_ClearList value)? clearList,
    required TResult orElse(),
  }) {
    if (selectUser != null) {
      return selectUser(this);
    }
    return orElse();
  }
}

abstract class _SelectUser implements SearchEvent {
  const factory _SelectUser({required final int index}) = _$SelectUserImpl;

  int get index;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectUserImplCopyWith<_$SelectUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearListImplCopyWith<$Res> {
  factory _$$ClearListImplCopyWith(
          _$ClearListImpl value, $Res Function(_$ClearListImpl) then) =
      __$$ClearListImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearListImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$ClearListImpl>
    implements _$$ClearListImplCopyWith<$Res> {
  __$$ClearListImplCopyWithImpl(
      _$ClearListImpl _value, $Res Function(_$ClearListImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearListImpl implements _ClearList {
  const _$ClearListImpl();

  @override
  String toString() {
    return 'SearchEvent.clearList()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearListImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name) searchUsers,
    required TResult Function(int index) selectUser,
    required TResult Function() clearList,
  }) {
    return clearList();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name)? searchUsers,
    TResult? Function(int index)? selectUser,
    TResult? Function()? clearList,
  }) {
    return clearList?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name)? searchUsers,
    TResult Function(int index)? selectUser,
    TResult Function()? clearList,
    required TResult orElse(),
  }) {
    if (clearList != null) {
      return clearList();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SearchUsers value) searchUsers,
    required TResult Function(_SelectUser value) selectUser,
    required TResult Function(_ClearList value) clearList,
  }) {
    return clearList(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SearchUsers value)? searchUsers,
    TResult? Function(_SelectUser value)? selectUser,
    TResult? Function(_ClearList value)? clearList,
  }) {
    return clearList?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SearchUsers value)? searchUsers,
    TResult Function(_SelectUser value)? selectUser,
    TResult Function(_ClearList value)? clearList,
    required TResult orElse(),
  }) {
    if (clearList != null) {
      return clearList(this);
    }
    return orElse();
  }
}

abstract class _ClearList implements SearchEvent {
  const factory _ClearList() = _$ClearListImpl;
}

/// @nodoc
mixin _$SearchState {
  bool? get loading => throw _privateConstructorUsedError;
  bool? get operationSuccess => throw _privateConstructorUsedError;
  bool? get operationFaield => throw _privateConstructorUsedError;
  List<UserDetailsModel>? get users => throw _privateConstructorUsedError;
  UserDetailsModel? get userDetailsModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)
        data,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)?
        data,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)?
        data,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Data value) data,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Data value)? data,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Data value)? data,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchStateCopyWith<SearchState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchStateCopyWith<$Res> {
  factory $SearchStateCopyWith(
          SearchState value, $Res Function(SearchState) then) =
      _$SearchStateCopyWithImpl<$Res, SearchState>;
  @useResult
  $Res call(
      {bool? loading,
      bool? operationSuccess,
      bool? operationFaield,
      List<UserDetailsModel>? users,
      UserDetailsModel? userDetailsModel});

  $UserDetailsModelCopyWith<$Res>? get userDetailsModel;
}

/// @nodoc
class _$SearchStateCopyWithImpl<$Res, $Val extends SearchState>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = freezed,
    Object? operationSuccess = freezed,
    Object? operationFaield = freezed,
    Object? users = freezed,
    Object? userDetailsModel = freezed,
  }) {
    return _then(_value.copyWith(
      loading: freezed == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool?,
      operationSuccess: freezed == operationSuccess
          ? _value.operationSuccess
          : operationSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
      operationFaield: freezed == operationFaield
          ? _value.operationFaield
          : operationFaield // ignore: cast_nullable_to_non_nullable
              as bool?,
      users: freezed == users
          ? _value.users
          : users // ignore: cast_nullable_to_non_nullable
              as List<UserDetailsModel>?,
      userDetailsModel: freezed == userDetailsModel
          ? _value.userDetailsModel
          : userDetailsModel // ignore: cast_nullable_to_non_nullable
              as UserDetailsModel?,
    ) as $Val);
  }

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDetailsModelCopyWith<$Res>? get userDetailsModel {
    if (_value.userDetailsModel == null) {
      return null;
    }

    return $UserDetailsModelCopyWith<$Res>(_value.userDetailsModel!, (value) {
      return _then(_value.copyWith(userDetailsModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DataImplCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$$DataImplCopyWith(
          _$DataImpl value, $Res Function(_$DataImpl) then) =
      __$$DataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? loading,
      bool? operationSuccess,
      bool? operationFaield,
      List<UserDetailsModel>? users,
      UserDetailsModel? userDetailsModel});

  @override
  $UserDetailsModelCopyWith<$Res>? get userDetailsModel;
}

/// @nodoc
class __$$DataImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$DataImpl>
    implements _$$DataImplCopyWith<$Res> {
  __$$DataImplCopyWithImpl(_$DataImpl _value, $Res Function(_$DataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = freezed,
    Object? operationSuccess = freezed,
    Object? operationFaield = freezed,
    Object? users = freezed,
    Object? userDetailsModel = freezed,
  }) {
    return _then(_$DataImpl(
      loading: freezed == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool?,
      operationSuccess: freezed == operationSuccess
          ? _value.operationSuccess
          : operationSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
      operationFaield: freezed == operationFaield
          ? _value.operationFaield
          : operationFaield // ignore: cast_nullable_to_non_nullable
              as bool?,
      users: freezed == users
          ? _value._users
          : users // ignore: cast_nullable_to_non_nullable
              as List<UserDetailsModel>?,
      userDetailsModel: freezed == userDetailsModel
          ? _value.userDetailsModel
          : userDetailsModel // ignore: cast_nullable_to_non_nullable
              as UserDetailsModel?,
    ));
  }
}

/// @nodoc

class _$DataImpl implements Data {
  const _$DataImpl(
      {this.loading,
      this.operationSuccess,
      this.operationFaield,
      final List<UserDetailsModel>? users,
      this.userDetailsModel})
      : _users = users;

  @override
  final bool? loading;
  @override
  final bool? operationSuccess;
  @override
  final bool? operationFaield;
  final List<UserDetailsModel>? _users;
  @override
  List<UserDetailsModel>? get users {
    final value = _users;
    if (value == null) return null;
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final UserDetailsModel? userDetailsModel;

  @override
  String toString() {
    return 'SearchState.data(loading: $loading, operationSuccess: $operationSuccess, operationFaield: $operationFaield, users: $users, userDetailsModel: $userDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.operationSuccess, operationSuccess) ||
                other.operationSuccess == operationSuccess) &&
            (identical(other.operationFaield, operationFaield) ||
                other.operationFaield == operationFaield) &&
            const DeepCollectionEquality().equals(other._users, _users) &&
            (identical(other.userDetailsModel, userDetailsModel) ||
                other.userDetailsModel == userDetailsModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      operationSuccess,
      operationFaield,
      const DeepCollectionEquality().hash(_users),
      userDetailsModel);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      __$$DataImplCopyWithImpl<_$DataImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)
        data,
  }) {
    return data(
        loading, operationSuccess, operationFaield, users, userDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)?
        data,
  }) {
    return data?.call(
        loading, operationSuccess, operationFaield, users, userDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool? loading,
            bool? operationSuccess,
            bool? operationFaield,
            List<UserDetailsModel>? users,
            UserDetailsModel? userDetailsModel)?
        data,
    required TResult orElse(),
  }) {
    if (data != null) {
      return data(
          loading, operationSuccess, operationFaield, users, userDetailsModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Data value) data,
  }) {
    return data(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Data value)? data,
  }) {
    return data?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Data value)? data,
    required TResult orElse(),
  }) {
    if (data != null) {
      return data(this);
    }
    return orElse();
  }
}

abstract class Data implements SearchState {
  const factory Data(
      {final bool? loading,
      final bool? operationSuccess,
      final bool? operationFaield,
      final List<UserDetailsModel>? users,
      final UserDetailsModel? userDetailsModel}) = _$DataImpl;

  @override
  bool? get loading;
  @override
  bool? get operationSuccess;
  @override
  bool? get operationFaield;
  @override
  List<UserDetailsModel>? get users;
  @override
  UserDetailsModel? get userDetailsModel;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

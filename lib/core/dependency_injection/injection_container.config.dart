// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../featuers/search/data/datasource/search_datasource.dart' as _i98;
import '../../featuers/search/data/repository/search_repository_impl.dart'
    as _i727;
import '../../featuers/search/domain/repository/search_repository.dart'
    as _i672;
import '../../featuers/search/domain/usecase/get_user_details_usecase.dart'
    as _i785;
import '../../featuers/search/domain/usecase/search_users_usecase.dart'
    as _i844;
import '../../featuers/search/presintation/bloc/search_bloc.dart' as _i89;
import '../handle_controller/handle_cubit.dart' as _i99;
import '../network_info/network_info.dart' as _i845;
import '../session_management/session.dart' as _i504;
import '../session_management/session_impl.dart' as _i1063;
import 'injection_container.dart' as _i809;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    final dataResourcesModule = _$DataResourcesModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.sharedPreferencesInstance,
      preResolve: true,
    );
    gh.factory<_i361.Dio>(() => appModule.dio);
    gh.factory<_i99.HandleCubit>(() => _i99.HandleCubit());
    gh.lazySingleton<_i845.NetworkInfo>(() => appModule.networkInfo);
    gh.lazySingleton<_i504.GlobalSession>(() => appModule.globalSession);
    gh.lazySingleton<_i973.InternetConnectionChecker>(
        () => appModule.internetConnectionChecker);
    gh.lazySingleton<_i409.GlobalKey<_i409.NavigatorState>>(
        () => appModule.navigatorKey);
    gh.lazySingleton<_i98.SearchDataResource>(
        () => dataResourcesModule.authDataresource);
    gh.lazySingleton<_i845.NetworkInfoImpl>(
        () => _i845.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()));
    gh.lazySingleton<_i672.SearchRepository>(
        () => _i727.SearchRepositoryImp(gh<_i98.SearchDataResource>()));
    gh.lazySingleton<_i1063.GlobalSessionImpl>(
        () => _i1063.GlobalSessionImpl(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i785.GetUserDetailsUseCase>(
        () => _i785.GetUserDetailsUseCase(gh<_i672.SearchRepository>()));
    gh.lazySingleton<_i844.SearchUsersUseCase>(
        () => _i844.SearchUsersUseCase(gh<_i672.SearchRepository>()));
    gh.factory<_i89.SearchBloc>(() => _i89.SearchBloc(
          searchUsersUseCase: gh<_i844.SearchUsersUseCase>(),
          getUserDetailsUseCase: gh<_i785.GetUserDetailsUseCase>(),
        ));
    return this;
  }
}

class _$AppModule extends _i809.AppModule {}

class _$DataResourcesModule extends _i809.DataResourcesModule {}

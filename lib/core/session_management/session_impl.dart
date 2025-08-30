// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';

import 'session.dart';

@lazySingleton
class GlobalSessionImpl implements GlobalSession {
  final SharedPreferences sharedPref;

  GlobalSessionImpl(this.sharedPref);

  @override
  void clear() {
    sharedPref.clear();
  }

  @override
  Future<List<UserDetailsModel>?> getUsersFromCache(String name) async {
    final jsonList = sharedPref.getStringList(name);
    if (jsonList == null) return null;
    return jsonList
        .map((e) => UserDetailsModel.fromJson(json.decode(e)))
        .toList();
  }

  @override
  Future<void> saveUsersToCache(
    String name,
    List<UserDetailsModel> users,
  ) async {

    final jsonList = users.map((e) => json.encode(e.toJson())).toList();
    await sharedPref.setStringList(name, jsonList); // key is search term
  }
}

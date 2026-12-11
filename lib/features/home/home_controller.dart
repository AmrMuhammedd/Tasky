import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:to_do_app/Models/task_model.dart';

import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class HomeController with ChangeNotifier {
  List<TaskModel> tasksList = [];
  String? username = "user";
  String? userImagePath;
  bool isLoading = true;

  void init() {
    loadUserData();
    notifyListeners();
  }

  void loadUserData() async {
    username = await PreferencesManager().getString(StorageKey.userName);
    userImagePath = await PreferencesManager().getString(StorageKey.userImage);

    notifyListeners();
  }
}

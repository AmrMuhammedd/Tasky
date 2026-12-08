import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:to_do_app/Models/task_model.dart';

import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class HomeController with ChangeNotifier {
  List<TaskModel> tasksList = [];
  String? username = "user";
  String? userImagePath;
  List<TaskModel> tasks = [];
  bool isLoading = true;
  int numberOfDone = 0;
  int numberOfTasks = 0;
  double percentage = 0;

 /* HomeController() {
    init();
  }*/

  void init() {
    loadUserData();
    loadtasks();
    calcPercentage();
    notifyListeners();
  }

  void loadtasks() async {
    isLoading = true;
    //  await Future.delayed(Duration(seconds: 1));

    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
      calcPercentage();
    }
    isLoading = false;
    notifyListeners();
  }

  void loadUserData() async {
    username = await PreferencesManager().getString(StorageKey.userName);
    userImagePath = await PreferencesManager().getString(StorageKey.userImage);

    notifyListeners();
  }

  calcPercentage() {
    numberOfDone = tasks.where((e) => e.isDone).length;
    numberOfTasks = tasks.length;
    percentage = numberOfTasks == 0 ? 0.0 : numberOfDone / numberOfTasks;
    notifyListeners();
  }

  doneTask(int index, bool? value) async {
    tasks[index].isDone = value ?? false;

    final updatedTask = tasks.map((element) => element.tojson()).toList();
    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
    calcPercentage();
    notifyListeners();
  }

  deleteTask(int? id) async {
    if (id == null) return;
    tasks.removeWhere((task) => task.id == id);
    calcPercentage();

    /// TODO : make shared method
    final updatedTask = tasks.map((element) => element.tojson()).toList();
    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
    notifyListeners();
  }
}

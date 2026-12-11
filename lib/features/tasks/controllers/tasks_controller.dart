import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:to_do_app/Models/task_model.dart';

import '../../../core/constants/storage_key.dart';
import '../../../core/services/preferences_manager.dart';

class TasksController extends ChangeNotifier {
  bool isLoading = false;
  List<TaskModel> tasks = [];
  List<TaskModel> todoTasks = [];
  List<TaskModel> completeTasks = [];
  List<TaskModel> highPriorityTasks = [];
  int numberOfDone = 0;
  int numberOfTasks = 0;
  double percentage = 0;

  void init() {
    _loadTasks();
  }

  /*void _loadTasks() async {
   *//* isLoading = true;
    //  await Future.delayed(Duration(seconds: 1));

    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
    _taskData();
      calcPercentage();
    }
    isLoading = false;
    notifyListeners();*//*

  }*/
  Future<void> _loadTasks() async {
    isLoading = true;
    notifyListeners();

    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
    } else {
      tasks = [];
    }

    _taskData();

    numberOfDone = tasks.where((e) => e.isDone).length;
    numberOfTasks = tasks.length;

    percentage = numberOfTasks == 0 ? 0 : numberOfDone / numberOfTasks;

    isLoading = false;
    notifyListeners();
  }
  deleteTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((task) => task.id == id);
    todoTasks.removeWhere((task) => task.id == id);
    completeTasks.removeWhere((task) => task.id == id);
    highPriorityTasks.removeWhere((task) => task.id == id);

    /// TODO : make shared method
    final updatedTask = tasks.map((element) => element.tojson()).toList();
    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
    calcPercentage();
    notifyListeners();
  }

  void doneHighPriorityTask(bool? value, int? index) async {
    if (index == null) return;
    highPriorityTasks[index].isDone = value ?? false;

    final newIndex = tasks.indexWhere(
      (e) => e.id == highPriorityTasks[index ?? 0].id,
    );
    tasks[newIndex] = highPriorityTasks[index];

    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(tasks.map((e) => e.tojson()).toList()),
    );

    _loadTasks();

    notifyListeners();
  }

  void doneCompleteTask(bool? value, int? index) async {
    if (index == null) return;
    completeTasks[index].isDone = value ?? false;

    final newIndex = tasks.indexWhere(
      (e) => e.id == completeTasks[index ?? 0].id,
    );
    tasks[newIndex] = completeTasks[index];

    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(tasks.map((e) => e.tojson()).toList()),
    );

    _loadTasks();

    notifyListeners();
  }

  void doneTodoTask(bool? value, int? index) async {
    if (index == null) return;
    todoTasks[index].isDone = value ?? false;
    calcPercentage();
    final newIndex = tasks.indexWhere((e) => e.id == todoTasks[index ?? 0].id);
    tasks[newIndex] = todoTasks[index];

    await PreferencesManager().setString(
      StorageKey.tasks,
      jsonEncode(tasks.map((e) => e.tojson()).toList()),
    );

    _loadTasks();

    notifyListeners();
  }

  void doneTask(bool? value, int? index) async {
    tasks[index!].isDone = value ?? false;
    calcPercentage();
    final updateTask = tasks.map((element) => element.tojson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updateTask));
    notifyListeners();
  }

  calcPercentage() {
    numberOfDone = tasks.where((e) => e.isDone).length;
    numberOfTasks = tasks.length;
    percentage = numberOfTasks == 0 ? 0.0 : numberOfDone / numberOfTasks;
    notifyListeners();
  }

  void _taskData() {
    todoTasks = tasks.where(((element) => !element.isDone)).toList();
    completeTasks = tasks.where(((element) => element.isDone)).toList();
    highPriorityTasks = tasks
        .where((element) => element.isHighPriority)
        .toList()
        .reversed
        .toList();
  }
}

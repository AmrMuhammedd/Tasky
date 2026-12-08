import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../../Models/task_model.dart';
import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class AddTaskController extends ChangeNotifier {

  final GlobalKey<FormState> key = GlobalKey<FormState>();

  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
  TextEditingController();
  bool isHighPriority = true;
  void addTask(BuildContext context) async{
    if (key.currentState?.validate() ?? false) {
      TaskModel taskmodel = TaskModel(
        taskName: taskNameController.text,
        taskDescription: taskDescriptionController.text,
        isHighPriority: isHighPriority,
        isDone: false,
      );

      final taskJson = await PreferencesManager().getString(
        StorageKey.tasks,
      );

      List<dynamic> listsOfTasks = [];

      if (taskJson != null) {
        listsOfTasks = jsonDecode(taskJson);
      }
      listsOfTasks.add(taskmodel.tojson());
      String tasksEncoded = jsonEncode(listsOfTasks);

      await PreferencesManager().setString(
        StorageKey.tasks,
        tasksEncoded,
      );

      Navigator.of(context).pop(true);
    } else {}
  }

  void toggle(bool value) {isHighPriority=value;
  notifyListeners();
  }
}

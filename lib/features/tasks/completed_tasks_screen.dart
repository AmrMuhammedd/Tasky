import 'dart:convert';

import 'package:flutter/material.dart';

import '../../Models/task_model.dart';
import '../../core/services/preferences_manager.dart';
import '../../core/components/task_list_widget.dart';

class CompletedTasksScreen extends StatefulWidget {
  const CompletedTasksScreen({super.key});

  @override
  State<CompletedTasksScreen> createState() => _CompletedTasksScreenState();
}

class _CompletedTasksScreenState extends State<CompletedTasksScreen> {
  List<TaskModel> completedTasks = [];
  bool isLoading = true;

  @override
  void initState() {
    //this method will do some things before this page will build
    // TODO: implement initState
    super.initState();

    _loadtasks();
  }

  _deleteTask(int? id) async {
    List<TaskModel> tasks = [];
    if (id == null) return;
    final taskJson = await PreferencesManager().getString('tasks');

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;
      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
      tasks.removeWhere((task) => task.id == id);

      setState(() {
        completedTasks.removeWhere((task) => task.id == id);
      });

      /// TODO : make shared method
      final updatedTask = tasks.map((element) => element.tojson()).toList();
      await PreferencesManager().setString("tasks", jsonEncode(updatedTask));
    }
  }

  void _loadtasks() async {
    setState(() {
      isLoading = true;
    });
    // await Future.delayed(Duration(seconds: 3));
    /* final pref = await SharedPreferences.getInstance();

    final taskJson = pref.getString("tasks");*/

    final taskJson = await PreferencesManager().getString('tasks');

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      setState(() {
        completedTasks = decoded
            .map((element) => TaskModel.fromjson(element))
            .where((element) => element.isDone)
            .toList();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.all(18),
          child: Text(
            "Completed Tasks",
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: isLoading
                ? Center(child: CircularProgressIndicator(color: Colors.white))
                : TaskListWidget(
                    tasks: completedTasks,
                    onTap: (value, index) async {
                      setState(() {
                        completedTasks[index!].isDone = value ?? false;
                      });

                      final updatedTask = completedTasks
                          .map((element) => element.tojson())
                          .toList();
                      /* final pref = await SharedPreferences.getInstance();

                      final allData = await PreferencesManager().getString(
                        'tasks',
                      );*/
                      final allData = await PreferencesManager().getString(
                        'tasks',
                      );

                      if (allData != null) {
                        List<TaskModel> allDataList =
                            (jsonDecode(allData) as List)
                                .map((element) => TaskModel.fromjson(element))
                                .toList();
                        final newIndex = allDataList.indexWhere(
                          (e) => e.id == completedTasks[index ?? 0].id,
                        );
                        allDataList[newIndex] = completedTasks[index];
                        // pref.setString("tasks", jsonEncode(allDataList));
                        /* await pref.setString(
                          "tasks",
                          jsonEncode(
                            allDataList.map((e) => e.tojson()).toList(),
                          ),
                        );*/
                        await PreferencesManager().setString(
                          'tasks',
                          jsonEncode(
                            allDataList.map((e) => e.tojson()).toList(),
                          ),
                        );

                        _loadtasks();
                      }

                      // pref.setString("tasks", jsonEncode(updatedTask));
                      // _loadtasks();
                    },
                    emptyMassage: "No Task Found",
                    onDelete: (int id) {
                      _deleteTask(id);
                    }, onEdit: () {
                      _loadtasks();
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

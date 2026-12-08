import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Models/task_model.dart';
import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';
import '../../core/components/task_list_widget.dart';

class HighPriorityScreen extends StatefulWidget {
  const HighPriorityScreen({super.key});

  @override
  State<HighPriorityScreen> createState() => _HighPriorityScreenState();
}

class _HighPriorityScreenState extends State<HighPriorityScreen> {
  List<TaskModel> HighPriorityTasks = [];
  bool isLoading = true;

  @override
  void initState() {
    //this method will do some things before this page will build
    // TODO: implement initState
    super.initState();

    _loadtasks();
  }

  _deleteTask(int? id) async {
    List<TaskModel>tasks=[];
    if (id == null) return;
    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;
      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
      tasks.removeWhere((task) => task.id == id);

      setState(() {
        HighPriorityTasks.removeWhere((task) => task.id == id);
      });

      /// TODO : make shared method
      final updatedTask = tasks.map((element) => element.tojson())
          .toList();
      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    }
  }

  void _loadtasks() async {
    setState(() {
      isLoading = true;
    });

    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      setState(() {
        HighPriorityTasks = decoded
            .map((element) => TaskModel.fromjson(element))
            .where((element) => element.isHighPriority)
            .toList()
            .reversed
            .toList();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("High Priority Tasks")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : TaskListWidget(
                tasks: HighPriorityTasks,
                onTap: (value, index) async {
                  setState(() {
                    HighPriorityTasks[index!].isDone = value ?? false;
                  });

                  final allData = await PreferencesManager().getString(StorageKey.tasks);

                  if (allData != null) {
                    List<TaskModel> allDataList = (jsonDecode(allData) as List)
                        .map((element) => TaskModel.fromjson(element))
                        .toList();
                    final newIndex = allDataList.indexWhere(
                      (e) => e.id == HighPriorityTasks[index ?? 0].id,
                    );
                    allDataList[newIndex] = HighPriorityTasks[index];

                    await PreferencesManager().setString(
                      StorageKey.tasks,
                      jsonEncode(allDataList.map((e) => e.tojson()).toList()),
                    );

                    _loadtasks();
                  }
                },
                emptyMassage: "No Task Found",
                onDelete: (int id) {
                  _deleteTask(id);
                }, onEdit: () {
                  _loadtasks();
                },
              ),
      ),
    );
  }
}

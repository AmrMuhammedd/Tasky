import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/task_model.dart';
import '../widgets/task_list_widget.dart';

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

  void _loadtasks() async {
    setState(() {
      isLoading = true;
    });
    // await Future.delayed(Duration(seconds: 3));
    final pref = await SharedPreferences.getInstance();

    final taskJson = pref.getString("tasks");

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      setState(() {
        HighPriorityTasks = decoded
            .map((element) => TaskModel.fromjson(element))
            .where((element) => element.isHighPriority)
            .toList().reversed.toList();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("High Priority Tasks"),),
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
            final pref = await SharedPreferences.getInstance();

            // final updatedTask = tasks
            //     .map((element) => element.tojson())
            //     .toList();
            final allData = pref.getString("tasks");
            if (allData != null) {
              List<TaskModel> allDataList =
              (jsonDecode(allData) as List)
                  .map((element) => TaskModel.fromjson(element))
                  .toList();
              final newIndex = allDataList.indexWhere(
                    (e) => e.id == HighPriorityTasks[index ?? 0].id,
              );
              allDataList[newIndex] = HighPriorityTasks[index];
              // pref.setString("tasks", jsonEncode(allDataList));
              await pref.setString(
                "tasks",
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
        ),
      ),
    );
  }
}

import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/features/add_task/add_task_screen.dart';
import 'package:to_do_app/features/home/components/achieved_tasks_widget.dart';
import 'package:to_do_app/features/home/components/high_priority_tasks_widget.dart';
import 'package:to_do_app/core/components/task_list_widget.dart';

import '../../core/services/preferences_manager.dart';
import '../../core/widgets/custom_svg_picture.dart';
import 'components/sliver_task_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username = "user";
  String ? userImagePath;
  List<TaskModel> tasks = [];
  bool isLoading = true;
  int numberOfDone = 0;
  int numberOfTasks = 0;
  double percentage = 0;

  @override
  void initState() {
    //this method will do some things before this page will build
    // TODO: implement initState
    super.initState();

    _loadusername();
    _loadtasks();
  }

  void _loadtasks() async {
    setState(() {
      isLoading = true;
    });
    //  await Future.delayed(Duration(seconds: 1));

    final taskJson = await PreferencesManager().getString('tasks');

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;

      setState(() {
        tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
        _calcPercentage();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  _doneTask(int index, bool? value) async {
    setState(() {
      tasks[index].isDone = value ?? false;
    });
    //final pref = await SharedPreferences.getInstance();

    final updatedTask = tasks.map((element) => element.tojson()).toList();
    // pref.setString("tasks", jsonEncode(updatedTask));
    await PreferencesManager().setString("tasks", jsonEncode(updatedTask));
  }

  _deleteTask(int? id) async {
    if (id == null) return;
    setState(() {
      tasks.removeWhere((task) => task.id == id);
      _calcPercentage();
    });

    /// TODO : make shared method
    final updatedTask = tasks.map((element) => element.tojson()).toList();
    await PreferencesManager().setString("tasks", jsonEncode(updatedTask));
  }

  _calcPercentage() {
    numberOfDone = tasks.where((e) => e.isDone).length;
    numberOfTasks = tasks.length;
    percentage = numberOfTasks == 0 ? 0.0 : numberOfDone / numberOfTasks;
  }

  void _loadusername() async {
    /*  final pref = await SharedPreferences.getInstance();
    username = pref.getString("username");*/


    username = await PreferencesManager().getString("username");
    userImagePath = await PreferencesManager().getString("user_image");


    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0XFF181818),
      floatingActionButton: SizedBox(
        width: 168,
        height: 40,
        child: FloatingActionButton.extended(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          backgroundColor: Color(0XFF15B86C),
          foregroundColor: Color(0XFFFFFCFC),
          onPressed: () async {
            final bool? result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddTask()),
            );
            if (result! && result != null) {
              _loadtasks();
            }
          },
          icon: Icon(Icons.add),
          label: Text("Add New Task" /*,style: TextStyle(fontSize: 14),*/),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      CircleAvatar(

                        backgroundImage:
                userImagePath==null?
                        AssetImage(
                          "assets/images/person2.png",
                        ):FileImage(File(userImagePath!)),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Good Evening ,$username ",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),

                          Text(
                            "One task at a time.One step closer.",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Yuhuu ,Your work Is",
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  Row(
                    children: [
                      Text(
                        "almost done ! ",
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      CustomSvgPicture.withoutColor(
                        path: "assets/images/waving-hand-medium-light-skin-tone-svgrepo-com 1.svg",
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  AchievedTasksWidget(
                    numberOfTasks: numberOfTasks,
                    numberOfDone: numberOfDone,
                    percentage: percentage,
                  ),

                  SizedBox(height: 8),

                  HighPriorityTasksWidget(
                    tasks: tasks,
                    refresh: _loadtasks,
                    onTap: (value, index) async {
                      _doneTask(index, value);
                      _calcPercentage();
                    },
                  ),
                  SizedBox(height: 24),
                  Text(
                    "My Tasks",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),

            isLoading
                ? SliverToBoxAdapter(
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
                : SliverTaskListWidget(
                    tasks: tasks,
                    onTap: (bool? value, int? index) async {
                      _doneTask(index!, value);

                      _calcPercentage();
                    },
                    emptyMassage: "No Data",
                    onDelete: (id) {
                      _deleteTask(id);
                    }, onEdit: () {
                      _loadtasks();
                    },
                  ),
          ],
        ),
      ),
    );
  }
}

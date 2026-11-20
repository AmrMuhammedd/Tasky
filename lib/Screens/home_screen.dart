import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/Screens/add_task_screen.dart';
import 'package:to_do_app/widgets/task_list_widget.dart';

import '../widgets/achieved_tasks_widget.dart';
import '../widgets/high_priority_tasks_widget.dart';
import '../widgets/sliver_task_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username = "user";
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
    final pref = await SharedPreferences.getInstance();

    final taskJson = pref.getString("tasks");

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
    final pref = await SharedPreferences.getInstance();

    final updatedTask = tasks.map((element) => element.tojson()).toList();
    pref.setString("tasks", jsonEncode(updatedTask));
  }

  _calcPercentage() {
    numberOfDone = tasks.where((e) => e.isDone).length;
    numberOfTasks = tasks.length;
    percentage = numberOfTasks == 0 ? 0.0 : numberOfDone / numberOfTasks;
  }

  void _loadusername() async {
    final pref = await SharedPreferences.getInstance();
    username = pref.getString("username");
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
          label: Text("Add New Task"),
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
                        backgroundImage: AssetImage(
                          "assets/images/person2.png",
                        ),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Good Evening ,$username ",
                            style: TextStyle(
                              color: Color(0XFFFFFCFC),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          Text(
                            "One task at a time.One step closer.",
                            style: TextStyle(
                              color: Color(0XFFC6C6C6),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Yuhuu ,Your work Is",
                    style: TextStyle(
                      fontSize: 32,
                      color: Color(0xFFFFFCFC),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "almost done ! ",
                        style: TextStyle(
                          fontSize: 32,
                          color: Color(0xFFFFFCFC),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SvgPicture.asset(
                        "assets/images/waving-hand-medium-light-skin-tone-svgrepo-com 1.svg",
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
                    /*listOfHighPriority: tasks
              .where((e) => e.isHighPriority)
              .toList(),*/
                    tasks: tasks,
                    refresh: _loadtasks,
                    onTap: (value, index) async {
                      // setState(() {
                      // tasks[index].isDone = value ?? false;
                      // });
                      // final pref = await SharedPreferences.getInstance();
                      //
                      // final updatedTask = tasks
                      // .map((element) => element.tojson())
                      // .toList();
                      // pref.setString("tasks", jsonEncode(updatedTask));
                      _doneTask(index, value);
                      _calcPercentage();
                    },
                  ),
                  SizedBox(height: 24),
                  Text(
                    "My Tasks",
                    style: TextStyle(
                      color: Color(0XFFFFFCFC),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            isLoading
                ? SliverToBoxAdapter(child: Center(child: CircularProgressIndicator(color: Colors.white)))
                : SliverTaskListWidget(
                    tasks: tasks,
                    onTap: (bool? value, int? index) async {

                      _doneTask(index!, value);
                      // _loadtasks();
                      _calcPercentage();
                    },
                    emptyMassage: "No Data",
                  ),
          ],
        ),
      ),
    );
  }
}

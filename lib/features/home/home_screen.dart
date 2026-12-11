import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:to_do_app/features/add_task/add_task_screen.dart';
import 'package:to_do_app/features/home/components/achieved_tasks_widget.dart';
import 'package:to_do_app/features/home/components/high_priority_tasks_widget.dart';
import 'package:to_do_app/features/home/home_controller.dart';

import '../../core/widgets/custom_svg_picture.dart';
import '../tasks/controllers/tasks_controller.dart';
import 'components/sliver_task_list_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller=context.read<HomeController>();
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController()..init(),
      child: Scaffold(
        // backgroundColor: Color(0XFF181818),
        floatingActionButton: SizedBox(
          width: 168,
          height: 40,
          child: Builder(
            builder: (contextController) {
              return FloatingActionButton.extended(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                backgroundColor: Color(0XFF15B86C),
                foregroundColor: Color(0XFFFFFCFC),
                onPressed: () async {
                  final bool? result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddTaskScreen()),
                  );
                  if (result! && result != null) {

                    contextController.read<TasksController>().init();
                    contextController.read<HomeController>().init();


                   // controller.loadtasks();
                  }
                },
                icon: Icon(Icons.add),
                label: Text("Add New Task" /*,style: TextStyle(fontSize: 14),*/),
              );
            }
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
                        Selector<HomeController, String?>(
                          selector: (context, HomeController controller) =>
                              controller.userImagePath,
                          builder: (context, userImagePath, child) {
                            return CircleAvatar(
                              backgroundImage: userImagePath == null
                                  ? AssetImage("assets/images/person2.png")
                                  : FileImage(File(userImagePath!)),
                            );
                          },
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Selector<HomeController, String?>(
                              selector: (context, HomeController controller) =>
                                  controller.username,
                              builder: (context, username, child) {
                                return Text(
                                  "Good Evening ,${username} ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                );
                              },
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
                    AchievedTasksWidget(),

                    SizedBox(height: 8),

                    HighPriorityTasksWidget(),
                    SizedBox(height: 24),
                    Text(
                      "My Tasks",
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),

              SliverTaskListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

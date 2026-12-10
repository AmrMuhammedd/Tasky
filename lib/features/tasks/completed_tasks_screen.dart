import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/features/tasks/controllers/tasks_controller.dart';

import '../../Models/task_model.dart';
import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';
import '../../core/components/task_list_widget.dart';

class CompletedTasksScreen extends StatelessWidget {
  const CompletedTasksScreen({super.key});

  /*_deleteTask(int? id) async {
    List<TaskModel> tasks = [];
    if (id == null) return;
    final taskJson = await PreferencesManager().getString(StorageKey.tasks);

    if (taskJson != null) {
      final decoded = jsonDecode(taskJson) as List<dynamic>;
      tasks = decoded.map((element) => TaskModel.fromjson(element)).toList();
      tasks.removeWhere((task) => task.id == id);

      setState(() {
        completedTasks.removeWhere((task) => task.id == id);
      });

      /// TODO : make shared method
      final updatedTask = tasks.map((element) => element.tojson()).toList();
      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    }
  }
*/


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) =>TasksController()..init(),
      builder: (context, child) {
        final controller=context.read<TasksController>();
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
                child
                    : Consumer<TasksController>(
                      builder: (BuildContext context,TasksController value, Widget? child) { return  controller.isLoading
                      ? Center(child: CircularProgressIndicator(color: Colors.white))
                       : TaskListWidget(
                        tasks:value.completeTasks,
                        onTap: (value, index) async {
                          controller.doneCompleteTask(value, index);
                         /* setState(() {
                            completedTasks[index!].isDone = value ?? false;
                          });

                          final updatedTask = completedTasks
                              .map((element) => element.tojson())
                              .toList();

                          final allData = await PreferencesManager().getString(
                            StorageKey.tasks,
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

                            await PreferencesManager().setString(
                              StorageKey.tasks,
                              jsonEncode(
                                allDataList.map((e) => e.tojson()).toList(),
                              ),
                            );

                            _loadtasks();
                          }

*/
                        },
                        emptyMassage: "No Task Found",
                        onDelete: (int id) {
                          value.deleteTask(id);
                        }, onEdit: () {
                        value.init();
                      },
                      );  },

                    ),
              ),
            ),
          ],
        );
      },

    );
  }
}

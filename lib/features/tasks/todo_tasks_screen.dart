import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:to_do_app/core/components/task_list_widget.dart';
import 'package:to_do_app/features/tasks/controllers/tasks_controller.dart';

import '../../Models/task_model.dart';
import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class TodoTasksScreen extends StatelessWidget {
  TodoTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TasksController>(
      create: (_) => TasksController()..init(),
      builder: (context, _) {
        final controller = context.read<TasksController>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(18),
              child: Text(
                "To Do Tasks",
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Consumer<TasksController>(
                  builder:
                      (
                        BuildContext context,
                        TasksController value,
                        Widget? child,
                      ) {
                        return controller.isLoading
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : TaskListWidget(
                                tasks: /*toDoTasks*/ value.todoTasks,
                                onTap: (value, index) {
                                  controller.doneTask(value, index);
                                },
                                emptyMassage: "No Task Found",
                                onDelete: (int id) {
                                  controller.deleteTask(id);
                                  // _deleteTask(id);
                                },
                                onEdit: () {
                                  controller.init();
                                },
                              );
                      },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/features/tasks/controllers/tasks_controller.dart';

import '../../Models/task_model.dart';
import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';
import '../../core/components/task_list_widget.dart';

class HighPriorityScreen extends StatelessWidget {
  const HighPriorityScreen({super.key});






  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>TasksController()..init(),
      builder: (context, child) {
        final controller =context.read<TasksController>();
        return Scaffold(
          appBar: AppBar(title: Text("High Priority Tasks")),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child:Consumer<TasksController>(builder: (context,TasksController value, child) {
              return controller. isLoading
                  ? Center(child: CircularProgressIndicator(color: Colors.white))
                  : TaskListWidget(
                tasks:value. highPriorityTasks,
                onTap: (value, index) async {
                 controller.doneHighPriorityTask(value, index);
                },
                emptyMassage: "No Task Found",
                onDelete: (int id) {
                  controller.deleteTask(id);
                }, onEdit: () {
                controller.init();
              },
              );
            },)
          ),
        );
      },

    );
  }
}

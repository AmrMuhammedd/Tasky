import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/core/constants/storage_key.dart';
import 'package:to_do_app/core/enums/task_item_actions_enum.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';

import '../services/preferences_manager.dart';
import '../widgets/custom_check_box.dart';
import '../widgets/cutom_text_form_feild_screen.dart';

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    super.key,
    required this.model,
    required this.onChange,
    required this.onDelete,
    required this.onEdit,
  });

  final TaskModel model;
  final Function(bool?) onChange;
  final Function(int) onDelete;
  final Function onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ThemeController.isDark()
              ? Colors.transparent
              : Color(0XFFD1DAD6),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 8),
          CustomCheckBox(
            value: model.isDone,
            onChanged: (bool? value) => onChange(value),
          ),
          /* Checkbox(
                          activeColor: Color(0xFF15B86C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(4),
                          ),
                          value: tasks[index].isDone,
                          onChanged: (value) async {
                            onTap(value, index);
                          },
                        ),*/
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  model.taskName ?? "",
                  style: model.isDone
                      ? Theme.of(context).textTheme.titleLarge
                      : Theme.of(context).textTheme.titleMedium,

                  /* TextStyle(
                    color: model.isDone
                        ? Color(0xFFA0A0A0)
                        : Color(0xFFFFFCFC),
                    fontSize: 16,
                    decoration: model.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: Color(0xFFA0A0A0),
                    overflow: TextOverflow.ellipsis,
                  ),*/
                  maxLines: 1,
                ),
                if (model.taskDescription.isNotEmpty)
                  Text(
                    model.taskDescription ?? "",
                    style: TextStyle(
                      color: Color(0xFFC6C6C6),
                      fontSize: 14,
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 1,
                  ),
              ],
            ),
          ),
          PopupMenuButton<TaskItemActionsEnum>(
            onSelected: (value) async {
              switch (value) {
                case TaskItemActionsEnum.delete:
                  return _showAlertDialog(context);
                // onDelete(model.id);
                case TaskItemActionsEnum.edit:
                  final result = await _showButtomSheet(context, model);
                  if (result==true) onEdit();

                case TaskItemActionsEnum.markAsDone:
                  onChange(!model.isDone);
                //   model.isDone ?onChange(false):onChange(true);
              }
            },
            icon: Icon(
              Icons.more_vert,
              color: ThemeController.isDark()
                  ? (model.isDone ? Color(0XFFA0A0A0) : Color(0XFFC6C6C6))
                  : (model.isDone ? Color(0XFF6A6A6A) : Color(0XFF3A4640)),
            ),
            itemBuilder: (context) => TaskItemActionsEnum.values.map((e) {
              return PopupMenuItem<TaskItemActionsEnum>(
                value: e,
                child: Text(e.name),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Delete Task"),
          content: Text("Are you sure you wanna to delete this task?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              onPressed: () {
                onDelete(model.id);
                Navigator.pop(context);
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> _showButtomSheet(BuildContext context, TaskModel model) {
    TextEditingController taskDescriptionController = TextEditingController(
      text: model.taskDescription,
    );
    TextEditingController taskNameController = TextEditingController(
      text: model.taskName,
    );

    GlobalKey<FormState> key = GlobalKey<FormState>();
    bool isHighPriority = model.isHighPriority;
    return showModalBottomSheet<bool>(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder:
              (BuildContext context, void Function(void Function()) setState) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                SizedBox(height: 30,),
                                CutomTextFormFeildScreen(
                                  title: "Task Name",
                                  taskDescriptionController: taskNameController,
                                  hintText: "Finish UI design for login screen",
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return "Write the task name";
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 20),

                                //  SizedBox(height: 8),
                                CutomTextFormFeildScreen(
                                  title: "Task Description",
                                  taskDescriptionController:
                                      taskDescriptionController,
                                  maxLines: 5,
                                  hintText: "Finish onboarding UI and hand off to devs by Thursday.",
                                ),

                                SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "High Priority",
                                      style: Theme.of(context).textTheme.titleMedium
                                    ),
                                    Switch(
                                      //   activeTrackColor: Color(0xFF15B86C),
                                      value: isHighPriority,
                                      onChanged: (value) {
                                        setState(() {
                                          isHighPriority = value;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        //  Spacer(),
                        ElevatedButton.icon(
                          icon: Icon(Icons.edit),
                          onPressed: () async {
                            //  print("Button Pressed");

                            if (key.currentState?.validate() ?? false) {
                              final taskJson = await PreferencesManager()
                                  .getString(StorageKey.tasks);

                              List<dynamic> listsOfTasks = [];
                              if (taskJson != null) {
                                listsOfTasks = jsonDecode(taskJson);
                              }
                              TaskModel newModel = TaskModel(
                                id: model.id,
                                taskName: taskNameController.text,
                                taskDescription: taskDescriptionController.text,
                                isHighPriority: isHighPriority,
                                isDone: model.isDone,
                              );
                              final item = listsOfTasks.firstWhere(
                                (e) => e['id'] == model.id,
                              );
                              final int index = listsOfTasks.indexOf(item);
                              listsOfTasks[index] = newModel.tojson();

                              String tasksEncoded = jsonEncode(listsOfTasks);

                              await PreferencesManager().setString(
                                StorageKey.tasks,
                                tasksEncoded,
                              );
                              Navigator.of(context).pop(true);
                            } else {
                              //  print("Validation Failed");
                            }
                          },
                          label: Text(
                            "Edit Task",
                            //  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
        );
      },
    );
  }
}

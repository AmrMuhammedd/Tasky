import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/core/enums/task_item_actions_enum.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';

import '../core/widgets/custom_check_box.dart';

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    super.key,
    required this.model,
    required this.onChange,
    required this.onDelete,
  });

  final TaskModel model;
  final Function(bool?) onChange;
  final Function(int) onDelete;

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
            onSelected: (value) {
              switch (value) {
                case TaskItemActionsEnum.delete:
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Delete Task"),
                        content: Text(
                          "Are you sure you wanna to delete this task?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Cancel"),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor:Colors.red,
                            ),
                            onPressed: () {
                              onDelete(model.id);
                              Navigator.pop(context);
                            },
                            child: Text("Delete",),
                          ),
                        ],
                      );
                    },
                  );
                // onDelete(model.id);
                case TaskItemActionsEnum.edit:
                  print(value);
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
}

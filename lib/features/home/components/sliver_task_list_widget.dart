import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/core/components/task_item_widget.dart';

import '../../../core/widgets/custom_check_box.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    this.emptyMassage, required this.onDelete,
    required this.onEdit
  });

  final List<TaskModel> tasks;
  final Function(bool?, int) onTap;
  final Function( int) onDelete;
  final Function onEdit;

  final String? emptyMassage;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? SliverToBoxAdapter(
            child: Center(
              child: Text(
                this.emptyMassage ?? "NO Data",
                style:
                Theme.of(context).textTheme.labelLarge
                /*TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),*/
              ),
            ),
          )
        : SliverPadding(
            padding: EdgeInsetsGeometry.only(bottom: 80),
            sliver: SliverList.separated(
              //  padding: EdgeInsets.only(bottom: 60),
              itemCount: tasks.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: TaskItemWidget(
                    model: tasks[index],
                    onChange: (value)  {
                      onTap(value, index);
                    }, onDelete: (int id) { onDelete(id); }, onEdit:()=>onEdit(),
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 8);
              },
            ),
          );
  }
}

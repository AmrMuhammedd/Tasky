import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:to_do_app/Models/task_model.dart';

import '../core/widgets/custom_check_box.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    this.emptyMassage,
  });

  final List<TaskModel> tasks;
  final Function(bool?, int) onTap;
  final String? emptyMassage;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? SliverToBoxAdapter(
            child: Center(
              child: Text(
                this.emptyMassage ?? "NO Data",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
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
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Color(0xFF282828),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        CustomCheckBox(
                          value: tasks[index].isDone,
                          onChanged: (value) async {
                            onTap(value, index);
                          },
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
                                tasks[index].taskName ?? "",
                                style: TextStyle(
                                  color: tasks[index].isDone
                                      ? Color(0xFFA0A0A0)
                                      : Color(0xFFFFFCFC),
                                  fontSize: 16,
                                  decoration: tasks[index].isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  decorationColor: Color(0xFFA0A0A0),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                              ),
                              if (tasks[index].taskDescription.isNotEmpty)
                                Text(
                                  tasks[index].taskDescription ?? "",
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
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.more_vert,
                            color: tasks[index].isDone
                                ? Color(0XFFA0A0A0)
                                : Color(0XFFC6C6C6),
                          ),
                        ),
                      ],
                    ),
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

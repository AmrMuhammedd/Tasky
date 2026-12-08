import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/features/home/home_controller.dart';
import 'package:to_do_app/features/tasks/high_priority_screen.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';
import 'package:to_do_app/core/widgets/custom_check_box.dart';

import '../../../core/widgets/custom_svg_picture.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  const HighPriorityTasksWidget({
    super.key,
    //  required this.listOfHighPriority,
/*    required this.onTap,
   *//* required this.tasks,*//*
    required this.refresh,*/
  });

  // final List<TaskModel> listOfHighPriority;
/*  final List<TaskModel> tasks;*/

/*  final Function(bool?, int) onTap;
  final Function refresh;*/

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(

      builder: (BuildContext context, HomeController controller, Widget? child) {
        final tasksList=controller.tasks;
        return Container(
          padding: EdgeInsets.all(16),
          width: double.infinity,

          decoration: BoxDecoration(
            color: /*const Color(0XFF282828),*/ Theme.of(context)
                .colorScheme
                .primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            //   alignment: Alignment.bottomRight,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "High Priority Tasks",
                      style: TextStyle(
                        color: Color(0XFF15B86C),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 8),
                    ...tasksList.reversed.where((e) => e.isHighPriority).take(4).map((
                        task,
                        ) {
                      return Row(
                        children: [
                          CustomCheckBox(
                            value: task.isDone,
                            onChanged: (value) async {
                              final index = tasksList.indexWhere(
                                    (e) => e.id == task.id,
                              );
                              controller.doneTask(index, value);
                             // onTap(value, index);
                            },
                          ),
                          Expanded(
                            child: Text(
                              task.taskName ?? "",
                              style: task.isDone
                                  ? Theme.of(context).textTheme.titleLarge
                                  : Theme.of(context).textTheme.titleMedium,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HighPriorityScreen();
                      },
                    ),
                  );
                  controller.loadtasks();
                 // refresh();
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    height: 56,
                    width: 48,
                    padding:  EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                      border: Border.all(color: ThemeController.isDark()? Color(0xFF6E6E6E):Color(0XFFD1DAD6)),
                    ),
                    child:
                    CustomSvgPicture(
                      path: "assets/images/arrow-up-right.svg",
                      height: 24,
                      width: 24,
                    ),

                  ),
                ),
              ),


            ],
          ),
        );
      },

    );
  }
}

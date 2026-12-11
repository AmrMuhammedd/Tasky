import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/features/home/home_controller.dart';
import 'package:to_do_app/features/tasks/controllers/tasks_controller.dart';

class AchievedTasksWidget extends StatelessWidget {
  const AchievedTasksWidget({
    super.key,
  });



  @override
  Widget build(BuildContext context) {
    return Consumer<TasksController>(
      builder: (BuildContext context, TasksController controller, Widget? child) {
        return  Container(
          padding: EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            // color: const Color(0XFF282828),
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),

          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      "Achieved Tasks",
                      style:Theme.of(context).textTheme.titleMedium
                  ),
                  Text(
                      "${controller.numberOfDone} Out of ${controller.numberOfTasks} Done",
                      style: Theme.of(context).textTheme.titleSmall
                  ),
                ],
              ),
              Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  Transform.rotate(
                    angle: -pi / 2,
                    child: SizedBox(
                      height: 48,
                      width: 48,
                      child: CircularProgressIndicator(
                        value: controller.percentage,
                        color: Color(0XFF15B86C),
                        backgroundColor: Color(0XFF6D6D6D),
                        strokeWidth: 4,
                        // strokeAlign:4,
                      ),
                    ),
                  ),
                  Text(
                      "${(controller.percentage * 100).toInt()}%",
                      style: Theme.of(context).textTheme.titleMedium
                  ),
                ],
              ),
            ],
          ),
        );
      },

    );
  }
}

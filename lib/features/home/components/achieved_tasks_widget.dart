import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AchievedTasksWidget extends StatelessWidget {
  const AchievedTasksWidget({
    super.key,
    required this.numberOfTasks,
    required this.numberOfDone,
    required this.percentage,
  });

  final int numberOfDone;

  final int numberOfTasks;

  final double percentage;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                "$numberOfDone Out of $numberOfTasks Done",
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
                    value: percentage,
                    color: Color(0XFF15B86C),
                    backgroundColor: Color(0XFF6D6D6D),
                    strokeWidth: 4,
                    // strokeAlign:4,
                  ),
                ),
              ),
              Text(
                "${(percentage * 100).toInt()}%",
                style: Theme.of(context).textTheme.titleMedium
              ),
            ],
          ),
        ],
      ),
    );
  }
}

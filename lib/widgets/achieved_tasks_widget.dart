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
      //  height: 72,
      //decoration: BoxDecoration(color: Color(0XFF282828)),
      decoration: BoxDecoration(
        color: const Color(0XFF282828),
        borderRadius: BorderRadius.circular(20),
        // border: Border.all(
        //   color: Colors.white,
        //   width: 2,
        // ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Achieved Tasks",
                style: TextStyle(
                  color: Color(0xFFFFFCFC),
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                "$numberOfDone Out of $numberOfTasks Done",
                style: TextStyle(
                  color: Color(0xFFC6C6C6),
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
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
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0XFFFFFCFC),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

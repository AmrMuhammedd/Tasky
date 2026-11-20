import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/Screens/high_priority_screen.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  const HighPriorityTasksWidget({
    super.key,
    //  required this.listOfHighPriority,
    required this.onTap,
    required this.tasks,
    required this.refresh
  });

  // final List<TaskModel> listOfHighPriority;
  final List<TaskModel> tasks;

  final Function(bool?, int) onTap;
  final Function refresh;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      width: double.infinity,

      decoration: BoxDecoration(
        color: const Color(0XFF282828),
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
                ...tasks.reversed.where((e) => e.isHighPriority).take(4).map((
                  element,
                ) {
                  return Row(
                    children: [
                      Checkbox(
                        activeColor: Color(0xFF15B86C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(4),
                        ),

                        value: element.isDone,
                        onChanged: (value) async {
                          final index = tasks.indexWhere(
                            (e) => e.id == element.id,
                          );
                          onTap(value, index);
                        },
                      ),
                      Expanded(
                        child: Text(
                          element.taskName ?? "",
                          style: TextStyle(
                            color: element.isDone
                                ? Color(0xFFA0A0A0)
                                : Color(0xFFFFFCFC),
                            fontSize: 16,
                            decoration: element.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: Color(0xFFA0A0A0),
                            overflow: TextOverflow.ellipsis,
                          ),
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
           await   Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return HighPriorityScreen();
                  },
                ),
              );
           refresh();
            },
            child: SvgPicture.asset(
              "assets/images/Frame 29.svg",
              width: 40,
              height: 40,
              colorFilter: ColorFilter.mode(Color(0XFF6E6E6E), BlendMode.dstIn),
            ),
          ),
        ],
      ),
    );
  }
}

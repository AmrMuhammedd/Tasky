import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:to_do_app/Models/task_model.dart';
import 'package:to_do_app/core/components/task_item_widget.dart';
import 'package:to_do_app/features/home/home_controller.dart';

import '../../../core/widgets/custom_check_box.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({
    super.key,
    /*
    required this.tasks,
*/
    // required this.onTap,
  /*  this.emptyMassage,*/
    /* required this.onDelete,
    required this.onEdit*/
  });

  /*  final List<TaskModel> tasks;*/
  /*  final Function(bool?, int) onTap;
  final Function( int) onDelete;
  final Function onEdit;*/

/*  final String? emptyMassage;*/

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder:
          (BuildContext context, HomeController controller, Widget? child) {
            final tasksList = controller.tasks;
            return controller.isLoading
                ? SliverToBoxAdapter(
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
                : tasksList.isEmpty
                ? SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                       "NO Data",
                        style: Theme.of(context).textTheme.labelLarge,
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
                      itemCount: tasksList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: TaskItemWidget(
                            model: tasksList[index],
                            onChange: (value) {
                              /* onTap(value, index);*/
                              controller.doneTask(index!, value);
                            },
                            onDelete: (int id) {
                              /*onDelete(id);*/
                              controller.deleteTask(id);
                            },
                            onEdit: () => /*onEdit()*/ controller.loadtasks(),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return const SizedBox(height: 8);
                      },
                    ),
                  );
          },
    );
  }
}

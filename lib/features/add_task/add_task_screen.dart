import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/features/add_task/add_task_controller.dart';
import '../../core/widgets/cutom_text_form_feild_screen.dart';
class AddTaskScreen extends StatelessWidget {
  AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AddTaskController>(
      create: (_) => AddTaskController(),
      builder: (context, /*child*/ _) {
       final controller= context.read<AddTaskController>();
        return Scaffold(
          appBar: AppBar(
            centerTitle: false,
            title: Text(
              "New Task",
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: controller.key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            CutomTextFormFeildScreen(
                              title: "Task Name",
                              taskDescriptionController: controller.taskNameController,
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
                              controller.taskDescriptionController,
                              maxLines: 5,
                              hintText: "Finish onboarding UI and hand off to devs by Thursday.",
                            ),

                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "High Priority",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                ),
                                Consumer<AddTaskController>(
                                  builder: (BuildContext context,AddTaskController value, Widget? child) {
                                    return  Switch(
                                      value: value.isHighPriority,
                                      onChanged: (value) {
                                        controller.toggle(value);

                                      },
                                    );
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
                      icon: Icon(Icons.add),
                      onPressed: () async {
                        context.read<AddTaskController>().addTask(context);

                      },
                      label: Text(
                        "Add Task",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

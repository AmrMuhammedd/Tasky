import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:to_do_app/Models/task_model.dart';

import '../core/services/preferences_manager.dart';
import '../core/widgets/cutom_text_form_feild_screen.dart';

class AddTask extends StatefulWidget {
  AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
      TextEditingController();

  bool isHighPriority = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //   backgroundColor: Color(0XFF181818),
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          "New Task",
          style: TextStyle(color: Color(0xFFFFFCFC), fontSize: 20),
        ),
        //   backgroundColor: Color(0XFF181818),

        // iconTheme: IconThemeData(color: Color(0xFFFFFCFC)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _key,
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
                          taskDescriptionController: taskNameController,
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
                          taskDescriptionController: taskDescriptionController,
                          maxLines: 5,
                          hintText: "Finish onboarding UI and hand off to devs by Thursday.",
                        ),

                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "High Priority",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFFFFFCFC),
                              ),
                            ),
                            Switch(
                              //   activeTrackColor: Color(0xFF15B86C),
                              value: isHighPriority,
                              onChanged: (value) {
                                setState(() {
                                  isHighPriority = value;
                                });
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
                  /* style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff15B86C),
                    foregroundColor: Color(0xffFFFCFC),
                    //   minimumSize: const Size(double.infinity, 50),
                    fixedSize: Size(MediaQuery.of(context).size.width, 50),
                  ),*/
                  onPressed: () async {
                    //  print("Button Pressed");

                    if (_key.currentState?.validate() ?? false) {
                      //  print("Validation Success");

                      TaskModel taskmodel = TaskModel(
                        taskName: taskNameController.text,
                        taskDescription: taskDescriptionController.text,
                        isHighPriority: isHighPriority,
                        isDone: false,
                      );

                      // final pref = await SharedPreferences.getInstance();
                      //
                      // final taskJson = pref.getString("tasks");
                      final taskJson = await PreferencesManager().getString(
                        'tasks',
                      );

                      List<dynamic> listsOfTasks = [];

                      if (taskJson != null) {
                        listsOfTasks = jsonDecode(taskJson);
                      }
                      listsOfTasks.add(taskmodel.tojson());
                      String tasksEncoded = jsonEncode(listsOfTasks);

                      // await pref.setString("tasks", tasksEncoded);
                      await PreferencesManager().setString(
                        'tasks',
                        tasksEncoded,
                      );

                      Navigator.of(context).pop(true);
                    } else {
                      //  print("Validation Failed");
                    }
                  },
                  label: Text(
                    "Add Task",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

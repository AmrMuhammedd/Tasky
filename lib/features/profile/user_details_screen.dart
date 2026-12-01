import 'dart:convert';

import 'package:flutter/material.dart';


import '../../Models/task_model.dart';
import '../../core/services/preferences_manager.dart';
import '../../core/widgets/cutom_text_form_feild_screen.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({
    super.key,
    required this.userName,
    required this.motivationQuote,
  });

  final String userName;
  final String? motivationQuote;

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  late final TextEditingController userNameController
  /*= TextEditingController()*/;

  late final TextEditingController motivationQuoteController
  /*=
      TextEditingController()*/
  ;

  final GlobalKey<FormState> _key = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // userNameController.text = widget.userName;
    userNameController = TextEditingController(text: widget.userName);
    motivationQuoteController = TextEditingController(
      text: widget.motivationQuote,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CutomTextFormFeildScreen(
                          title: "UserName",
                          taskDescriptionController: userNameController,
                          hintText: "Usama Elgendy",
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter User Name";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),

                        CutomTextFormFeildScreen(
                          title: "Motivation Quote",
                          taskDescriptionController: motivationQuoteController,
                          maxLines: 6,
                          hintText: "One task at a time. One step closer.",
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter Motivation Quote🤦‍♂️";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // Spacer(),
                ElevatedButton(
                  // icon: Icon(Icons.add),

                  onPressed: () async {
                    if (_key.currentState!.validate()) {
                      /*  final pref = await SharedPreferences.getInstance();



                      await pref.setString("username", userNameController.text);
                      await pref.setString(
                        "motivation_quote",
                        motivationQuoteController.text,
                      );
*/
                      await PreferencesManager().setString(
                        "username",
                        userNameController.text,
                      );

                      await PreferencesManager().setString(
                        "motivation_quote",
                        motivationQuoteController.text,
                      );

                      ;
                      Navigator.pop(context, true);
                    }
                  },
                  child: Text(
                    "Save Changes",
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

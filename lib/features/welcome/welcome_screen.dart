import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:to_do_app/core/constants/storage_key.dart';

import 'package:to_do_app/features/home/home_screen.dart';
import 'package:to_do_app/features/navigation/main_screen.dart';
import 'package:to_do_app/core/widgets/custom_svg_picture.dart';

import '../../core/services/preferences_manager.dart';
import '../../core/widgets/cutom_text_form_feild_screen.dart';

class WelcomeScreen extends StatefulWidget {
  WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  //String name = "";
  TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _key = new GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0XFF181818),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              //to warp with use alt+enter
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 80),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomSvgPicture.withoutColor(
                      path: "assets/images/Vector.svg",
                      height: 42,
                      width: 42,
                    ),
                    SizedBox(width: 16),
                    Text(
                      "Tasky",

                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ],
                ),
                SizedBox(height: 108),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Welcome To Tasky ",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    CustomSvgPicture.withoutColor(
                      path: "assets/images/waving-hand-medium-light-skin-tone-svgrepo-com 1.svg",
                    ),
                  ],
                ),
                Text(
                  "Your productivity journey starts here.",
                  style: Theme.of(context).textTheme.displaySmall!
                      .copyWith(fontSize: 16),
                ),
                SizedBox(height: 24),
                CustomSvgPicture.withoutColor(
                  path: "assets/images/boy_set.svg",
                  height: 200,
                  width: 215,
                ),

                SizedBox(height: 24),

                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CutomTextFormFeildScreen(
                        title: "Full Name",
                        taskDescriptionController: controller,
                        maxLines: 1,
                        hintText: "e.g. Sarah Khalid",
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please Enter Your Full Name️";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () async {
                         // print(controller.text);
                          _key.currentState?.validate();
                          if (controller.text.trim().isNotEmpty) {
                            //.trim() y3ny yshel ay space mwgood 3shan lw el user kateeb space only
                            //  controller.clear(); //بيمسح الي مكتوب
                            await PreferencesManager().setString(
                              StorageKey.userName,
                              controller.value.text,
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainScreen(),
                              ),
                            );
                          } else {
                            ///TODO: show SnackBar
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Please Enter Your Full Name️0"),
                              ),
                            );
                          }
                        },
                        child: Text(
                          "Let’s Get Started",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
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

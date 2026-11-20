import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app/Screens/home_screen.dart';
import 'package:to_do_app/Screens/main_screen.dart';

import '../core/widgets/cutom_text_form_feild_screen.dart';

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
                    // Image(image: AssetImage("assets/images/Vector.png"),
                    //   height: 42,
                    //   width: 42,),

                    SvgPicture.asset(
                      "assets/images/Vector.svg",
                      height: 42,
                      width: 42,
                    ),
                    SizedBox(width: 16),
                    Text(
                      "Tasky",
                      style: TextStyle(
                        color: Color(0XFFFFFFFF),
                        fontSize: 28,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 108),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Welcome To Tasky ",
                      style: TextStyle(
                        color: Color(0XFFFFFCFC),
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    //  Image(image: AssetImage("assets/images/waving-hand-medium-light-skin-tone-svgrepo-com 1.png"))
                    SvgPicture.asset(
                      "assets/images/waving-hand-medium-light-skin-tone-svgrepo-com 1.svg",
                    ),
                  ],
                ),
                Text(
                  "Your productivity journey starts here.",
                  style: TextStyle(
                    color: Color(0XFFFFFCFC),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 24),
                SvgPicture.asset(
                  "assets/images/boy_set.svg",
                  width: 215,
                  height: 200,
                ),
                SizedBox(height: 24),

                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /*         */
                      /*  Text(
                        "Full Name",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),*/
                      /*
                      SizedBox(height: 8),


                      TextFormField(
                        // onChanged: (value) {
                        //   // print(value);
                        //   name = value;
                        // },
                        controller: controller,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return "Enter valid Full name";
                        },
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "e.g. Sarah Khalid",

                          //  hint: Text("e.g. Sarah Khalid"),
                          filled: true,
                          fillColor: Color(0xff282828),
                          hintStyle: TextStyle(color: Color(0xFF6D6D6D)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        cursorColor: Colors.white,
                      ),*/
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
                        /*  style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff15B86C),
                          foregroundColor: Color(0xffFFFCFC),
                          //   minimumSize: const Size(double.infinity, 50),
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            50,
                          ),
                        ),*/
                        onPressed: () async {
                          print(controller.text);
                          _key.currentState?.validate();
                          if (controller.text.trim().isNotEmpty) {
                            //.trim() y3ny yshel ay space mwgood 3shan lw el user kateeb space only
                            //  controller.clear(); //بيمسح الي مكتوب
                            final pref = await SharedPreferences.getInstance();
                            await pref.setString(
                              "username",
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
                                content: Text("Please Enter Your Full Name️"),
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

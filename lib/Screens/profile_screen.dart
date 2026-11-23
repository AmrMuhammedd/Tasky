import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:to_do_app/Screens/user_details_screen.dart';
import 'package:to_do_app/Screens/welcome_screen.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';
import 'package:to_do_app/main.dart';

import '../core/services/preferences_manager.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? username;
  String? motivationQuote;
  bool isLoading = true;

  @override
  void initState() {
    //this method will do some things before this page will build
    // TODO: implement initState
    super.initState();

    _loadData();
  }

  void _loadData() async {
    // final pref = await SharedPreferences.getInstance();

    setState(() {
      username = PreferencesManager().getString('username');
      motivationQuote =
          PreferencesManager().getString('motivation_quote') ??
          "One task at a time. One step closer.";

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 8),
                  child: Text(
                    "My Profile",
                    style: TextStyle(fontSize: 20, color: Color(0XFFFFFCFC)),
                  ),
                ),
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: AlignmentGeometry.bottomRight,
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              "assets/images/person2.png",
                            ),
                            radius: 60,
                            backgroundColor: Colors.transparent,
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Color(0XFF282828),
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                color: Color(0XFFFFFCFC),
                                size: 26,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        (username?.isNotEmpty == true)
                            ? username!
                            : "user name",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFFFFCFC),
                        ),
                      ),
                      Text(
                        motivationQuote ??
                            "One task at a time. One step closer.",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFC6C6C6),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  "Profile Info",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Color(0XFFFFFCFC),
                  ),
                ),
                SizedBox(height: 24),

                ListTile(
                  onTap: () async {
                    ///TODO : on tap
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return UserDetailsScreen(
                            userName: username ?? "",
                            motivationQuote: motivationQuote ?? "",
                          );
                        },
                      ),
                    );
                    if (result && result != null) {
                      _loadData();
                    }
                  },
                  contentPadding: EdgeInsetsGeometry.all(0),
                  title: Text(
                    "User Details",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFFFFFCFC),
                    ),
                  ),
                  leading: SvgPicture.asset("assets/images/profile_person.svg"),
                  trailing: SvgPicture.asset("assets/images/back.svg"),
                ),
                //SizedBox(height: 24),
                Divider(color: Color(0XFF6E6E6E), thickness: 1),
                ListTile(
                  contentPadding: EdgeInsetsGeometry.all(0),
                  title: Text(
                    "Dark Mode",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFFFFFCFC),
                    ),
                  ),
                  leading: SvgPicture.asset("assets/images/moon-01.svg"),
                  trailing: ValueListenableBuilder(
                    valueListenable: ThemeController.themeNotifier,
                    builder: (BuildContext context, value, Widget? child) {
                      return Switch(
                        value:
                        value ==
                            ThemeMode.dark,
                        //if value equal true this will assign true(dark) else will assign false(light)
                        onChanged: (value) async {
                          ThemeController.toggleTheme();
                        },
                      );
                    },
                  ),
                ),

                Divider(color: Color(0XFF6E6E6E), thickness: 1),
                ListTile(
                  onTap: () async {
                    /// TODO : Logout
                    //  ..0final pref = await SharedPreferences.getInstance();
                    PreferencesManager().remove("username");
                    PreferencesManager().remove("motivation_quote");
                    PreferencesManager().remove("tasks");

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return WelcomeScreen();
                        },
                      ),
                      (Route<dynamic> route) =>
                          false, //da 3ashan yromve kol el pages el 2bal kda
                    );
                  },
                  contentPadding: EdgeInsetsGeometry.all(0),
                  title: Text(
                    "Log Out",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFFFFFCFC),
                    ),
                  ),
                  leading: SvgPicture.asset("assets/images/logout.svg"),
                  trailing: SvgPicture.asset("assets/images/back.svg"),
                ),
              ],
            ),
          );
  }
}

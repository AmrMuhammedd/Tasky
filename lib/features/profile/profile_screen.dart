import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:to_do_app/core/constants/storage_key.dart';

import 'package:to_do_app/features/profile/user_details_screen.dart';
import 'package:to_do_app/features/welcome/welcome_screen.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';
import 'package:to_do_app/core/widgets/custom_svg_picture.dart';
import 'package:to_do_app/main.dart';

import '../../core/services/preferences_manager.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? username;
  String? motivationQuote;
  String ? userImagePath;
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
      username = PreferencesManager().getString(StorageKey.userName);
      userImagePath = PreferencesManager().getString(StorageKey.userImage);

      motivationQuote =
          PreferencesManager().getString(StorageKey.motivationQuote) ??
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
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: AlignmentGeometry.bottomRight,
                        children: [
                          CircleAvatar(
                            backgroundImage: userImagePath == null
                                ? AssetImage("assets/images/person2.png")
                                : FileImage(File(userImagePath!)),
                            radius: 60,
                            backgroundColor: Colors.transparent,
                          ),
                          GestureDetector(
                            onTap: () async {

                              showImageSourceDialog(context, (XFile file) {
                                _saveImage(file);
                                setState(() {
                                  userImagePath = file.path;
                                });
                              });
                            },
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                //  color: Color(0XFFFFFCFC),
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
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        motivationQuote ??
                            "One task at a time. One step closer.",
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  "Profile Info",
                  style: Theme.of(context).textTheme.labelSmall,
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
                  title: Text("User Details"),
                  leading: CustomSvgPicture(
                    path: "assets/images/profile_person.svg",
                  ),
                  trailing: CustomSvgPicture(path: "assets/images/back.svg"),
                ),
                //SizedBox(height: 24),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsetsGeometry.all(0),
                  title: Text("Dark Mode"),
                  leading: CustomSvgPicture(path: "assets/images/moon-01.svg"),

                  trailing: ValueListenableBuilder(
                    valueListenable: ThemeController.themeNotifier,
                    builder: (BuildContext context, value, Widget? child) {
                      return Switch(
                        value: value == ThemeMode.dark,
                        //if value equal true this will assign true(dark) else will assign false(light)
                        onChanged: (value) async {
                          ThemeController.toggleTheme();
                        },
                      );
                    },
                  ),
                ),

                Divider(),
                ListTile(
                  onTap: () async {
                    /// TODO : Logout
                    //  ..0final pref = await SharedPreferences.getInstance();
                    PreferencesManager().remove(StorageKey.userName);
                    PreferencesManager().remove(StorageKey.motivationQuote);
                    PreferencesManager().remove(StorageKey.tasks);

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
                  title: Text("Log Out"),
                  leading: CustomSvgPicture(path: "assets/images/logout.svg"),

                  trailing: CustomSvgPicture(path: "assets/images/back.svg"),
                ),
              ],
            ),
          );
  }

  Future<void> _saveImage(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
  final newFile=  await File(file.path).copy("${appDir.path}/${file.name}");
  PreferencesManager().setString(StorageKey.userImage, newFile.path);
  }
}

void showImageSourceDialog(BuildContext context, Function(XFile) selectedFile) {
  showDialog(
    context: context,
    builder: (context) {
      return SimpleDialog(
        title: Text(
          "Choose Image Source",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);

              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.camera,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            padding: EdgeInsets.all(16),

            child: Row(
              children: [
                Icon(Icons.camera_alt_rounded),
                SizedBox(width: 8),
                Text("Camara"),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.photo_library),
                SizedBox(width: 8),
                Text("Gallery"),
              ],
            ),
          ),
        ],
      );
    },
  );
}

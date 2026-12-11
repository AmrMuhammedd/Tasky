import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/core/constants/storage_key.dart';
import 'package:to_do_app/features/navigation/main_screen.dart';
import 'package:to_do_app/features/tasks/controllers/tasks_controller.dart';
import 'package:to_do_app/features/welcome/welcome_screen.dart';
import 'package:to_do_app/core/theme/dark_theme.dart';
import 'package:to_do_app/core/theme/light_theme.dart';
import 'package:to_do_app/core/theme/theme_controller.dart';

import 'features/home/home_screen.dart';
import 'core/services/preferences_manager.dart';

/*ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);*/

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesManager().init();
  ThemeController().init();
  String? username = PreferencesManager().getString(StorageKey.userName);

  runApp(MyApp(username: username));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.username});

  final String? username;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (BuildContext context, value, Widget? child) {
        return ChangeNotifierProvider<TasksController>(
          create: (_) =>TasksController()..init(),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'TO DO APP',
            darkTheme: darkTheme.copyWith(
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff15B86C),
                  foregroundColor: Color(0xffFFFCFC),
                  textStyle: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),
                  fixedSize: Size(MediaQuery.of(context).size.width, 50),
                ),
              ),
            ),
            themeMode: value,
            theme: lightTheme.copyWith(
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff15B86C),
                  foregroundColor: Color(0xffFFFCFC),
                  textStyle: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),
                  fixedSize: Size(MediaQuery.of(context).size.width, 50),
                ),
              ),
            ),

            home: username == null ? WelcomeScreen() : MainScreen(),
          ),
        );
      },
    );
    //   home: OnBoradingScreen(),);
  }
}

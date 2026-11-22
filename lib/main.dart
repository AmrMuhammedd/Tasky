import 'package:flutter/material.dart';
import 'package:to_do_app/Screens/main_screen.dart';
import 'package:to_do_app/Screens/welcome_screen.dart';
import 'package:to_do_app/core/theme/dark_theme.dart';
import 'package:to_do_app/core/theme/light_theme.dart';

import 'Screens/home_screen.dart';
import 'core/services/preferences_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  /* final pref = await SharedPreferences.getInstance();
  String? username = pref.getString("username");*/
  // PreferencesManager preferencesManager=PreferencesManager();
  await PreferencesManager().init();
  String? username = PreferencesManager().getString("username");
  runApp(MyApp(username: username));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.username});

  final String? username;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TO DO APP',
      theme: lightTheme.copyWith(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff15B86C),
            foregroundColor: Color(0xffFFFCFC),
            fixedSize: Size(MediaQuery.of(context).size.width, 50),
          ),
        ),
      ),

      home: username == null ? WelcomeScreen() : MainScreen(),
    );
    //   home: OnBoradingScreen(),);
  }
}

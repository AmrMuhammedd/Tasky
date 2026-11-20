import 'package:flutter/material.dart';
import 'package:to_do_app/Screens/main_screen.dart';
import 'package:to_do_app/Screens/welcome_screen.dart';

import 'Screens/home_screen.dart';
import 'core/services/preferences_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 /* final pref = await SharedPreferences.getInstance();
  String? username = pref.getString("username");*/
  // PreferencesManager preferencesManager=PreferencesManager();
  await PreferencesManager().init();
  String? username =  PreferencesManager().getString("username");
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
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0XFF181818),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0XFF181818),
          titleTextStyle: TextStyle(color: Color(0xFFFFFCFC), fontSize: 20),
          centerTitle: false,
          iconTheme: IconThemeData(color: Color(0xFFFFFCFC)),
        ),
        switchTheme: SwitchThemeData(
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Color(0xFF15B86C);
            } else
              return Colors.white;
          }),
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            } else
              return Color(0xFF9E9E9E);
          }),
          trackOutlineColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.transparent;
            } else
              return Color(0xFF9E9E9E);
          }),
          trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return 0;
            } else
              return 2;
          }),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff15B86C),
            foregroundColor: Color(0xffFFFCFC),

            fixedSize: Size(MediaQuery.of(context).size.width, 50),
          ),
        ),

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),

      home: username == null ? WelcomeScreen() : MainScreen(),
    );
    //   home: OnBoradingScreen(),);
  }
}

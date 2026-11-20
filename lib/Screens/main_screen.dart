import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:to_do_app/Screens/completed_tasks_screen.dart';
import 'package:to_do_app/Screens/home_screen.dart';
import 'package:to_do_app/Screens/profile_screen.dart';
import 'package:to_do_app/Screens/tasks_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> _screen = [
    HomeScreen(),
    TasksScreen(),
    CompletedTasksScreen(),
    ProfileScreen(),
  ];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (int? index) {
          setState(() {
            _currentIndex = index ?? 0;
          });
        },
        currentIndex: _currentIndex,
        backgroundColor: Color(0XFF181818),
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Color(0XFFC6C6C6),

        selectedItemColor: Color(0XFF15B86C),
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/home.svg",
              colorFilter: ColorFilter.mode(
                _currentIndex == 0 ? Color(0XFF15B86C) : Color(0XFFC6C6C6),
                BlendMode.srcIn,
              ),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/todo.svg",
              colorFilter: ColorFilter.mode(
                _currentIndex == 1 ? Color(0XFF15B86C) : Color(0XFFC6C6C6),
                BlendMode.srcIn,
              ),
            ),

            label: "To Do",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/completed.svg",
              colorFilter: ColorFilter.mode(
                _currentIndex == 2 ? Color(0XFF15B86C) : Color(0XFFC6C6C6),
                BlendMode.srcIn,
              ),
            ),
            label: "Completed",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/profile.svg",
              colorFilter: ColorFilter.mode(
                _currentIndex == 3 ? Color(0XFF15B86C) : Color(0XFFC6C6C6),
                BlendMode.srcIn,
              ),
            ),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(child: _screen[_currentIndex]),
    );
  }
}

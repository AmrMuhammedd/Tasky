import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primaryContainer: Color(0XFFFFFFFF),
    secondary: Color(0XFF161F1B),
  ),
  scaffoldBackgroundColor: Color(0XFFF6F7F9),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0XFFFFFFFF),
    titleTextStyle: TextStyle(color: Color(0xFF161F1B), fontSize: 20),
    centerTitle: true,
    iconTheme: IconThemeData(color: Color(0xFF161F1B)),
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
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0XFF15B86C),
    foregroundColor: Color(0XFFFFFCFC),
    extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),

    /*
       TextStyle(fontSize: 14,fontWeight: FontWeight.w500)*/
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xff15B86C),
      foregroundColor: Color(0xffFFFCFC),
      /*  textStyle: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),*/
      //fixedSize: Size(MediaQuery.of(context).size.width, 50),

      // fixedSize: Size(double.infinity, 50),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor:WidgetStateProperty.all( Colors.black),

    )
  ),
  textTheme: TextTheme(
    labelSmall: TextStyle(
      color: Color(0XFF161F1B),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    titleLarge: TextStyle(
      fontWeight: FontWeight.w400,

      color: Color(0XFF6A6A6A),
      fontSize: 16,
      //fontWeight: FontWeight.w400,
      decoration: TextDecoration.lineThrough,

      decorationColor: Color(0xFF49454F),
      overflow: TextOverflow.ellipsis,
    ),
    titleMedium: TextStyle(
      color: Color(0XFF161F1B),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: TextStyle(
      color: Color(0XFF3A4640),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      color: Color(0xFF161F1B),
      fontWeight: FontWeight.w400,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      color: Color(0xFF161F1B),
      fontWeight: FontWeight.w400,
    ),
    displayLarge: TextStyle(
      fontSize: 32,
      color: Color(0xFF161F1B),
      fontWeight: FontWeight.w400,
    ),
    labelMedium: TextStyle(color: Colors.black, fontSize: 16),
  ),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xFF9E9E9E)),
    filled: true,
    fillColor: Color(0xffFFFFFF),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0XFFD1DAD6), width: 1),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: .5, color: Colors.red),
    ),
    focusColor: Color(0XFFD1DAD6),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0XFFD1DAD6), width: 1),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0XFFD1DAD6), width: 1),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
    side: BorderSide(color: Color(0XFFD1DAD6), width: 2),
  ),
  iconTheme: IconThemeData(color: Color(0XFF161F1B)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0XFF161F1B),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
    dividerTheme: DividerThemeData(
        color: Color(0XFFD1DAD6),
        thickness: 1
    ),
    textSelectionTheme: TextSelectionThemeData(
        cursorColor: Colors.black,
      selectionHandleColor: Colors.black,
      selectionColor: Colors.grey
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0XFFF6F7F9),
      type: BottomNavigationBarType.fixed,
      unselectedItemColor: Color(0XFF3A4640),

      selectedItemColor: Color(0XFF14A662),
    ),
  splashFactory: NoSplash.splashFactory,
    popupMenuTheme: PopupMenuThemeData(
        color: Color(0XFFF6F7F9),
        shape: RoundedRectangleBorder(
          //  side: BorderSide(color:Color(0XFF15B86C),width: 1 ),
            borderRadius: BorderRadiusGeometry.circular(16)),
        elevation: 10,
        shadowColor:Color(0XFF15B86C),
        labelTextStyle:WidgetStatePropertyAll(
            TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
              color: Colors.black
            )
        )
    )
  // colorScheme: .fromSeed(seedColor: Colors.deepPurple),
);

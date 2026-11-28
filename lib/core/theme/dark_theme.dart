import 'package:flutter/material.dart';

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primaryContainer: Color(0XFF282828),
    secondary: Color(0XFFFFFCFC),
  ),
  scaffoldBackgroundColor: Color(0XFF181818),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0XFF181818),
    titleTextStyle: TextStyle(color: Color(0xFFFFFCFC), fontSize: 20),
    centerTitle: true,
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
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0XFF15B86C),
    foregroundColor: Color(0XFFFFFCFC),
    extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    /*
       TextStyle(fontSize: 14,fontWeight: FontWeight.w500)*/
  ),
    textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor:WidgetStateProperty.all( Color(0XFFFFFCFC)),

        )
    ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xff15B86C),
      foregroundColor: Color(0xffFFFCFC),
      /*
      textStyle: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),
*/
      //fixedSize: Size(MediaQuery.of(context).size.width, 50),

      // fixedSize: Size(double.infinity, 50),
    ),
  ),
  textTheme: TextTheme(
    labelSmall: TextStyle(
      color: Color(0XFFFFFCFC),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    //done task
    titleLarge: TextStyle(
      fontWeight: FontWeight.w400,
      color: Color(0XFFA0A0A0),
      fontSize: 16,
      //fontWeight: FontWeight.w400,
      decoration: TextDecoration.lineThrough,

      decorationColor: Color(0xFFA0A0A0),
      overflow: TextOverflow.ellipsis,
    ),
    titleMedium: TextStyle(
      color: Color(0XFFFFFCFC),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: TextStyle(
      color: Color(0XFFC6C6C6),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      color: Color(0XFFFFFFFF),
      fontWeight: FontWeight.w400,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      color: Color(0XFFFFFFFF),
      fontWeight: FontWeight.w400,
    ),
    displayLarge: TextStyle(
      fontSize: 32,
      color: Color(0xFFFFFCFC),
      fontWeight: FontWeight.w400,
    ),
    labelMedium: TextStyle(color: Colors.white, fontSize: 16),
  ),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xFF6D6D6D)),
    filled: true,
    fillColor: Color(0xff282828),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: .5, color: Colors.red),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
    side: BorderSide(color: Color(0XFF6E6E6E), width: 2),
  ),
  iconTheme: IconThemeData(color: Color(0XFFFFFCFC)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0XFFFFFCFC),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
  dividerTheme: DividerThemeData(
    color: Color(0XFF6E6E6E),
    thickness: 1
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.white,
    selectionHandleColor: Colors.white,
      selectionColor: Colors.grey

  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0XFF181818),
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Color(0XFFC6C6C6),

    selectedItemColor: Color(0XFF15B86C),
  ),
  splashFactory: NoSplash.splashFactory,
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0XFF181818),
    shape: RoundedRectangleBorder(
        side: BorderSide(color:Color(0XFF15B86C),width: 1 ),
        borderRadius: BorderRadiusGeometry.circular(16)),
    elevation: 10,
    shadowColor:Color(0XFF15B86C),
    labelTextStyle:WidgetStatePropertyAll(
        TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400
        )
    )
  )

  //  colorScheme: .fromSeed(seedColor: Colors.deepPurple),
);

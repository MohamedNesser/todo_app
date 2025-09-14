
import 'package:flutter/material.dart';

class AppTheme{


  static final ThemeData Lightmode = ThemeData(
      appBarTheme: AppBarTheme(
       backgroundColor: Color(0xff5D9CEC),

        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22
        ),
        centerTitle: true,
        elevation: 0,
      ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
     backgroundColor: Colors.transparent,
         showUnselectedLabels: false,
         elevation: 0,
    )
  );
}

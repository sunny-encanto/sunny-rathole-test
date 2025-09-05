
import 'package:flutter/material.dart';

ThemeData get theme => ThemeHelper().themeData();
ThemeColorCode get appTheme => ThemeHelper().themeColors();

class ThemeHelper{

 ThemeData _getThemeData(){
   return ThemeData(
     useMaterial3: true,
       scaffoldBackgroundColor: appTheme.backgroundColor);

 }
ThemeColorCode _getThemeColors(){
   return ThemeColorCode();
}
ThemeData themeData()=>_getThemeData();
 ThemeColorCode themeColors()=> _getThemeColors();
}


class ThemeColorCode{
  Color get backgroundColor => Colors.grey.shade100;
  Color get primaryBlue => Colors.blue;
  Color get white => Colors.white;
  Color get black => Colors.black;
  Color get red => Colors.red;
  Color get grey => Colors.grey;
}


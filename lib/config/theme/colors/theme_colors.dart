import 'package:flutter/material.dart';

extension BuildContextExt on BuildContext {
  CustomTheme get theme => AppTheme.getCurrent(context: this);
}

class AppTheme {
  // CustomTheme abekti o'zida light modeni saqlaydi
  static final CustomTheme _light = CustomTheme(
    themeData: ThemeData(
      brightness: Brightness.light,
      fontFamily: "Montserrat",
    ),
    black: Color(0xFF161616),

    white: Color(0xFFFFFFFF),

    primary: Color(0xFFEC8C2F),

    // backgroundGradient: LinearGradient(
    //   begin: Alignment.topLeft,
    //   end: Alignment.bottomRight,
    //   stops: [0, 1],
    //   colors: [
    //     Color.fromRGBO(246, 247, 250, 1),
    //     Color.fromRGBO(247, 247, 251, 1),
    //   ],
    // ),
  );
  // CustomTheme abekti o'zida dark modeni saqlaydi
  static final CustomTheme _dark = CustomTheme(
    themeData: ThemeData(brightness: Brightness.dark, fontFamily: "Montserrat"),
    black: Color(0xFF161616),
    white: Colors.black,
    primary: Colors.red,
  );

  // hozirgi mode ni oliberadi dark/light
  static CustomTheme getCurrent({required BuildContext context}) {
    return Theme.of(context).brightness == Brightness.dark ? _dark : _light;
  }

  // bu funksa context.theme.blue dib ishlatishimiz uchun kerek
  static CustomTheme getTheme({required Brightness brightness}) {
    return brightness == Brightness.dark ? _dark : _light;
  }

  // static bool getMode({required Brightness brightness}) {
  //   return brightness == Brightness.light ? true : false;
  // }
}

// dark/light mode ranglarini olib ishlatishimiz uchun kere class
class CustomTheme {
  final ThemeData themeData;
  final Color white;
  final Color black;
  final Color primary;

  CustomTheme({
    required this.themeData,
    required this.white,
    required this.black,
    required this.primary,
  });
}

import 'package:flutter/material.dart';

class ThemeNotifier {
  // ValueNotifier yaratdig ilovani light yoki dark mode ligini saqlash va ishlatish uchun
  static final ValueNotifier<Brightness> appBrightness =
      ValueNotifier<Brightness>(Brightness.light);

  //  bu funksa qachonki ishlidi sistemadan dark/light mode o'zgartirsa
  static void changeBrightness(Brightness brightness) {
    appBrightness.value = brightness;
  }

  // bu funksa qachonki ishlidi ilovani o'zidan dark/light mode o'zgartirsa
  static void toggleTheme() {
    appBrightness.value = appBrightness.value == Brightness.dark
        ? Brightness.light
        : Brightness.dark;
  }
}

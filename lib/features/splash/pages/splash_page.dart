import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../router/routes_name.dart';
import '../../../static_variable/static_variable.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _toggled = false;

  void _changeColors() {
    setState(() {
      _toggled = !_toggled;
    });
  }

  @override
  void initState() {
    Timer(Duration(seconds: 1), () {
      _changeColors();
    });

    Timer(Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RoutesName.onboardingPage,
        (route) => false,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    appDefaultBottomPadding = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 1), // animatsiya vaqti
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: _toggled
            ? Colors.white
            : Color.fromRGBO(37, 41, 216, 1), // fon rangi
        child: Center(
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(
              begin: Colors.white,
              end: _toggled ? Color.fromRGBO(37, 41, 216, 1) : Colors.white,
            ),
            duration: const Duration(seconds: 1),
            builder: (context, color, child) {
              return SvgPicture.asset(
                "assets/svg_icons/logo.svg",
                colorFilter: ColorFilter.mode(
                  color ?? Colors.white,
                  BlendMode.srcIn,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../components/buttons/animated_button.dart';
import '../../../components/buttons/primary_button.dart';
import '../../../config/navigators/navigators.dart';

class DeleteWord extends StatefulWidget {
  const DeleteWord({super.key});

  @override
  State<DeleteWord> createState() => _DeleteWordState();
}

class _DeleteWordState extends State<DeleteWord>
    with SingleTickerProviderStateMixin {
  bool showText = false;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    Timer(Duration(milliseconds: 1500), () {
      setState(() {
        showText = true;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            AnimatedAlign(
              alignment: Alignment.center,
              duration: Duration(milliseconds: 600),
              curve: Curves.easeOut,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 600),
                height: showText ? 180 : 200,
                child: Lottie.asset(
                  'assets/animation/Success.json',
                  controller: _controller,
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                  repeat: false,
                  onLoaded: (comp) {
                    _controller.duration = comp.duration;
                    _controller.forward();
                  },
                ),
              ),
            ),

            /// TEXT ANIMATION
            AnimatedSwitcher(
              duration: Duration(milliseconds: 600),
              child: showText
                  ? Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Text(
                        "Tarix muvaffaqiyatli tozalandi.",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(17, 17, 17, 1),
                        ),
                      ),
                    )
                  : SizedBox(),
            ),

            Spacer(),

            /// BUTTON ANIMATION
            AnimatedSwitcher(
              duration: Duration(milliseconds: 600),
              child: showText
                  ? Padding(
                      padding: EdgeInsets.only(bottom: 24.h),
                      child: AnimatedButton(
                        button: PrimaryButton(
                          title: "Ortga qaytish",
                          isMarginOff: false,
                        ),
                        onTap: () => pop(context),
                      ),
                    )
                  : SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  const AnimatedButton({super.key, required this.button, required this.onTap});
  final Widget button;
  final Function() onTap;

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 1.0;

  bool clickOne = true;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.95); // kichrayadi
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0); // qaytadi
  }

  void _onTapCancel() {
    setState(() => _scale = 1.0); // bekor qilinsa ham qaytadi
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Timer(Duration(milliseconds: 200), () {
          widget.onTap();
        });
      },
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: Duration(milliseconds: 100),
        child: widget.button,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LanguageSwapWidget extends StatelessWidget {
  final bool swapped;

  final VoidCallback onSwap;

  const LanguageSwapWidget({
    super.key,
    required this.swapped,

    required this.onSwap,
  });

  @override
  Widget build(BuildContext context) {
    Widget german = _langCard("Nemis", "assets/svg_icons/german.svg");
    Widget uzbek = _langCard("O'zbek", "assets/svg_icons/uzbek.svg");

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            transitionBuilder: (child, animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: swapped ? uzbek : german,
          ),
        ),

        SizedBox(width: 6.w),

        GestureDetector(
          onTap: onSwap,
          child: SvgPicture.asset(
            "assets/svg_icons/swap_icon.svg",
            width: 33.w,
            height: 33.w,
          ),
        ),

        SizedBox(width: 6.w),

        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            transitionBuilder: (child, animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(-1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: swapped ? german : uzbek,
          ),
        ),
      ],
    );
  }

  Widget _langCard(String name, String flag) {
    return Container(
      key: ValueKey(name),
      height: 48.h,
      decoration: BoxDecoration(
        color: Color.fromRGBO(248, 249, 250, 1),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(flag),
          SizedBox(width: 9.w),
          Text(
            name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(0, 0, 0, 1),
            ),
          ),
        ],
      ),
    );
  }
}

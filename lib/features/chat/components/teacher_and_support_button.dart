import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class TeacherAndSupportButton extends StatelessWidget {
  const TeacherAndSupportButton({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.buttonColor,
    required this.titleBoxColor,
    required this.isActiveIndex,
    required this.buttonIndex,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String subtitle;
  final Color buttonColor;
  final Color titleBoxColor;
  final int isActiveIndex;
  final int buttonIndex;
  final Function(int index) onTap;

  bool get isSmall => isActiveIndex != 0 && isActiveIndex != buttonIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        onTap(buttonIndex);
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: isSmall
                ? EdgeInsets.symmetric(horizontal: 10.w).copyWith(top: 10.h)
                : EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 16.h),
            height: isActiveIndex == buttonIndex ? 215.h : 156.h,
            width: isActiveIndex == 0
                ? (MediaQuery.of(context).size.width - 40.w) / 2
                : isActiveIndex == buttonIndex
                ? (MediaQuery.of(context).size.width - 40.w) / 2 + 45.w
                : (MediaQuery.of(context).size.width - 40.w) / 2 - 45.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: buttonColor,
            ),
            child: Column(
              crossAxisAlignment: isSmall
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  padding: isSmall
                      ? EdgeInsets.all(8.w)
                      : EdgeInsets.only(
                          left: 12.w,
                          right: 18.w,
                          top: 15.h,
                          bottom: 15.h,
                        ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: titleBoxColor,
                  ),
                  height: isSmall ? 32.h : 48.h,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 100),
                        width: isSmall ? 16.w : 24.w,
                        height: isSmall ? 16.w : 24.w,
                        child: SvgPicture.asset(icon),
                      ),
                      Gap(isSmall ? 6.w : 10.w),
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 100),
                        style: TextStyle(
                          fontSize: isSmall ? 12 : 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        child: Text(title),
                      ),
                    ],
                  ),
                ),

                Gap(16.h),

                /// Subtitle
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 100),
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  child: Text(subtitle),
                ),
              ],
            ),
          ),
          if (buttonIndex == 1)
            Positioned(
              right: -15.w,
              bottom: -16.h,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Opacity(
                  opacity: 0.1,
                  child: SvgPicture.asset(
                    "assets/svg_icons/teather_button_back_icon.svg",
                    height: isSmall
                        ? 109.h
                        : isActiveIndex == 0
                        ? 109.h
                        : 146.h,
                    width: isSmall
                        ? 81.w
                        : isActiveIndex == 0
                        ? 104.w
                        : 125.w,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

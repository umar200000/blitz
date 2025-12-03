import 'package:blitz/config/navigators/navigators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BackTopButton extends StatelessWidget {
  const BackTopButton({
    super.key,
    this.title,
    this.subtitle,
    this.frontIcon,
    this.frontOnTap,
    this.endIcon,
    this.endOnTap,
    this.turnOffPadding = true,
  });
  final String? title;
  final String? subtitle;
  final String? endIcon;
  final String? frontIcon;
  final Function()? endOnTap;
  final Function()? frontOnTap;
  final bool turnOffPadding;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: turnOffPadding ? 0 : 16.w,
      ).copyWith(top: 5.h),
      child: SizedBox(
        height: 48.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                if (frontOnTap != null) {
                  frontOnTap!();
                } else {
                  pop(context);
                }
              },

              child: SvgPicture.asset(
                frontIcon ?? "assets/svg_icons/arrow_left.svg",
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title ?? "",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: Color.fromRGBO(0, 0, 0, 1),
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle ?? "",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromRGBO(170, 170, 170, 1),
                      height: 1,
                    ),
                  ),
              ],
            ),
            endIcon != null
                ? GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      if (endOnTap != null) {
                        endOnTap!();
                      }
                    },
                    child: SvgPicture.asset(endIcon!),
                  )
                : SizedBox(width: 24.w, height: 24.h),
          ],
        ),
      ),
    );
  }
}

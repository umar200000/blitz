import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class ProfileContent extends StatelessWidget {
  const ProfileContent({
    super.key,
    required this.title,
    required this.onTap,
    required this.svg,
    this.endTitle,
    this.turnOffBottomPadding = true,
  });
  final String title;
  final String svg;
  final Function() onTap;
  final String? endTitle;
  final bool turnOffBottomPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {},
            child: Row(
              children: [
                SvgPicture.asset(svg),
                Gap(16.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Color.fromRGBO(0, 0, 0, 1),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),

                if (endTitle != null)
                  Padding(
                    padding: EdgeInsets.only(right: 4),
                    child: Text(
                      endTitle!,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(170, 170, 170, 1),
                      ),
                    ),
                  ),
                SvgPicture.asset(
                  "assets/svg_icons/arrow_right.svg",
                  colorFilter: ColorFilter.mode(
                    Color.fromRGBO(170, 170, 170, 1),
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (turnOffBottomPadding) Gap(6.h),
        if (turnOffBottomPadding)
          Padding(
            padding: EdgeInsets.only(bottom: 6.h, left: 16.w + 28),
            child: Divider(
              height: 0,
              color: Color.fromRGBO(170, 170, 170, 1),
              thickness: 0.2,
            ),
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class HeaderPart extends StatelessWidget {
  const HeaderPart({super.key, required this.title, this.subtitle});
  final String title;
  final String? subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(
          "assets/svg_icons/logo.svg",
          width: 143.w,
          height: 45.h,
        ),
        Gap(32.h),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff242424),
            height: 24 / 18,
          ),
        ),
        Gap(10.h),
        if (subtitle != null)
          Padding(
            padding: EdgeInsets.only(bottom: 32.h),
            child: Text(
              subtitle!,
              style: TextStyle(
                letterSpacing: 0.5,
                fontWeight: FontWeight.w500,
                color: Color(0xff888888),
                height: 20 / 14,
              ),
            ),
          ),
      ],
    );
  }
}

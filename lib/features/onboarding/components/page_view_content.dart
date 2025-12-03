import 'package:blitz/components/buttons/animated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../components/buttons/primary_button.dart';

class PageViewContent extends StatelessWidget {
  const PageViewContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
    required this.height,
    required this.width,
  });
  final String title;
  final String subtitle;
  final String imagePath;
  final double width;
  final double height;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.03,
            ),
          ),
          Gap(16.h),
          Text(subtitle, style: TextStyle(fontSize: 16, color: Colors.white)),
          Gap(10.h),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                imagePath,
                width: width,
                height: height,
                fit: BoxFit.cover,
              ),
            ],
          ),
          Spacer(),
          AnimatedButton(
            onTap: onTap,
            button: PrimaryButton(
              title: "Davom etish",
              textColor: Color(0xff000000),
              buttonColor: Color(0xffF8F9FA),
            ),
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}

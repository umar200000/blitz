import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../content_title.dart';

class ServiceBox extends StatelessWidget {
  const ServiceBox({super.key});

  Widget contentBox({
    required String icon,
    required Color color,
    required String title,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: Color.fromRGBO(248, 249, 250, 1),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: SvgPicture.asset(icon),
            ),
            Gap(8.w),
            Text(
              title,
              style: TextStyle(fontSize: 16, color: Color.fromRGBO(0, 0, 0, 1)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: ContentTitle(title: "Service"),
        ),
        Gap(24.h),
        SizedBox(
          width: MediaQuery.of(context).size.width - 32.w,

          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(right: 8.w),
              child: Row(
                children: [
                  contentBox(
                    color: Color.fromRGBO(255, 124, 48, 1),
                    icon: "assets/svg_icons/translation.svg",
                    title: "Translation",
                    onTap: () {
                      pushNamed(context, RoutesName.translationPage);
                    },
                  ),
                  contentBox(
                    color: Color.fromRGBO(255, 187, 0, 1),
                    icon: "assets/svg_icons/exam.svg",
                    title: "Exam",
                    onTap: () {},
                  ),
                  contentBox(
                    color: Color.fromRGBO(3, 137, 255, 1),
                    icon: "assets/svg_icons/invite.svg",
                    title: "Invite",
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

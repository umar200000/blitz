import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/features/chat/components/teacher_and_support_button.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../components/buttons/animated_button.dart';
import '../../../components/buttons/primary_button.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  int isActiveIndex = 0;

  void clickTeacherAndSupportButton(int index) {
    if (isActiveIndex != index) {
      setState(() {
        isActiveIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // isActiveIndex = 0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(60.h),
          SvgPicture.asset(
            "assets/svg_icons/logo.svg",
            width: 143.w,
            height: 45.h,
          ),
          Gap(32.h),
          Text(
            "Mavjud chat turlari bo‘limi",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
              height: 24 / 20,
              color: Color.fromRGBO(27, 31, 34, 1),
            ),
          ),
          Gap(4.h),
          Text(
            "Kim bilan bog’lanmoqchisiz",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              letterSpacing: 0.5,
              color: Color.fromRGBO(136, 136, 136, 1),
            ),
          ),
          Gap(80.h),
          Row(
            children: [
              TeacherAndSupportButton(
                title: "O’qituvchi",
                subtitle: "Dars, vazifa, progress haqida savollar",
                icon: "assets/svg_icons/teacher2.svg",
                buttonColor: Color.fromRGBO(3, 137, 255, 1),
                titleBoxColor: Color.fromRGBO(38, 153, 255, 1),
                isActiveIndex: isActiveIndex,
                buttonIndex: 1,
                onTap: clickTeacherAndSupportButton,
              ),
              Gap(8.w),
              TeacherAndSupportButton(
                title: "Support",
                subtitle: "To’lov, login, texnik xatoliklar",
                icon: "assets/svg_icons/support.svg",
                buttonColor: Color.fromRGBO(255, 124, 48, 1),
                titleBoxColor: Color.fromRGBO(255, 165, 113, 1),
                isActiveIndex: isActiveIndex,
                buttonIndex: 2,
                onTap: clickTeacherAndSupportButton,
              ),
            ],
          ),
          Spacer(),
          AnimatedButton(
            button: PrimaryButton(
              title: "Bog’lanish",
              buttonColor: isActiveIndex == 0
                  ? Color.fromRGBO(248, 249, 250, 1)
                  : null,
              textColor: isActiveIndex == 0
                  ? Color.fromRGBO(136, 136, 136, 1)
                  : null,
              showBorder: isActiveIndex == 0,
            ),
            onTap: () {
              if (isActiveIndex != 0) {
                pushNamed(
                  context,
                  RoutesName.chatPlacePage,
                  arguments: isActiveIndex == 1 ? "O’qituvchi" : "Support",
                );
              }
            },
          ),
          Gap(84.h),
        ],
      ),
    );
  }
}

import 'package:blitz/components/buttons/animated_button.dart';
import 'package:blitz/components/buttons/primary_button.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../components/text_fields/register_text_field.dart';
import '../components/header_part.dart';
import '../components/student_mode_box.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  int studentIndex = 1;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isHiddenPassword = true;

  void chooseStudentMode(int index) {
    if (studentIndex != index) {
      setState(() {
        studentIndex = index;
      });
    }
  }

  void changeHidden() {
    setState(() {
      isHiddenPassword = !isHiddenPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Gap(30.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(30.h),
                    HeaderPart(
                      title: "Kirish",
                      subtitle:
                          "Tizimga kirish uchun telefon raqamingizni kiritng",
                    ),
                    StudentModeBox(
                      onTap: chooseStudentMode,
                      studentIndex: studentIndex,
                    ),
                    Gap(32.h),
                    RegisterTextField(
                      title: "Telefon raqam",
                      textEditingController: phoneNumberController,
                      checkNumber: () {
                        setState(() {});
                      },
                      isNumber: true,
                    ),
                    Gap(16.h),
                    RegisterTextField(
                      suffixOnTap: changeHidden,
                      title: "Parol",
                      textEditingController: passwordController,
                      hint: "Parol",
                      isHidden: isHiddenPassword,
                      suffixIcon: "assets/svg_icons/hidden.svg",
                    ),
                    Gap(10.h),
                    Text(
                      "Admin tomonidan berilgan parolni kiriting",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        letterSpacing: 0.5,
                        color: Color.fromRGBO(136, 136, 136, 1),
                      ),
                    ),
                    Gap(24.h),
                    if (studentIndex == 1)
                      PrimaryButton(
                        title: "Google orqali kirish",
                        onTap: () {},
                        buttonColor: Colors.white,
                        textColor: Color.fromRGBO(136, 136, 136, 1),
                        showBorder: true,
                        preIcon: "assets/images/google.png",
                      ),
                  ],
                ),
              ),
            ),
            if (MediaQuery.of(context).viewInsets.bottom == 0 ||
                MediaQuery.of(context).viewInsets.bottom < 200)
              Column(
                children: [
                  Gap(10.h),
                  AnimatedButton(
                    onTap: () {
                      Navigator.pushNamed(context, RoutesName.pinPutLogIn);
                    },
                    button: PrimaryButton(title: "Kirish", isMarginOff: false),
                  ),
                  Gap(24.h),
                  Text.rich(
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                      color: Color.fromRGBO(136, 136, 136, 1),
                      height: 24 / 16,
                    ),
                    TextSpan(
                      children: [
                        TextSpan(text: "Hisobingiz yo'qmi?"),
                        TextSpan(
                          text: " Ro'yxatdan o'ting",
                          style: TextStyle(
                            color: Color.fromRGBO(37, 41, 216, 1),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(
                                context,
                                RoutesName.registerPage,
                              );
                              // Navigator.push(...) yoki boshqa funksiya
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            Gap(16.h),
          ],
        ),
      ),
    );
  }
}

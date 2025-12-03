import 'package:blitz/components/buttons/animated_button.dart';
import 'package:blitz/components/buttons/primary_button.dart';
import 'package:blitz/components/text_fields/register_text_field.dart';
import 'package:blitz/config/navigators/navigators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../log_in/components/header_part.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(30.h),
                    HeaderPart(title: "Ro’yhatdan o’tish"),

                    RegisterTextField(
                      textEditingController: fullNameController,
                      title: "Ism/Familiya",
                      hint: "Ism va Familiya",
                    ),

                    RegisterTextField(
                      showPadding: true,
                      textEditingController: emailController,
                      title: "Email",
                      hint: "Email",
                    ),

                    RegisterTextField(
                      showPadding: true,
                      textEditingController: phoneController,
                      title: "Telefon raqam",
                      isNumber: true,
                      checkNumber: () {
                        setState(() {});
                      },
                    ),

                    RegisterTextField(
                      showPadding: true,
                      textEditingController: passwordController,
                      title: "Parol",
                      hint: "Parol",
                    ),

                    RegisterTextField(
                      showPadding: true,
                      textEditingController: repeatPasswordController,
                      title: "Parolni tasdiqlash",
                      hint: "Parolni tasdiqlash",
                    ),
                    Gap(20.h),
                  ],
                ),
              ),
            ),
            Gap(6.h),
            AnimatedButton(
              onTap: () {
                pop(context);
              },
              button: PrimaryButton(isMarginOff: false, title: "Tasdiqlash"),
            ),
            Gap(24.h),
          ],
        ),
      ),
    );
  }
}

import 'package:blitz/components/buttons/animated_button.dart';
import 'package:blitz/components/buttons/primary_button.dart';
import 'package:blitz/features/log_in/components/header_part.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../components/pin_put_page.dart';

class PinPutLogIn extends StatefulWidget {
  const PinPutLogIn({super.key});

  @override
  State<PinPutLogIn> createState() => _PinPutLogInState();
}

class _PinPutLogInState extends State<PinPutLogIn> {
  final TextEditingController textEditingController = TextEditingController();
  int checker = 0;
  void onChanged(String code) {
    if (checker == 1 && code.length == 4) {
      setState(() {
        checker = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(60.h),
              HeaderPart(
                title: "Kirish",
                subtitle: "Telefon raqamingizga yuborilgan parolni kiriting",
              ),
              Gap(8.h),
              PinPutPage(
                textEditingController: textEditingController,
                onChanged: onChanged,
                checker: checker,
              ),
              Spacer(),
              AnimatedButton(
                onTap: () {},
                button: PrimaryButton(
                  buttonColor: Colors.white,
                  showBorder: true,
                  title: "Parolni qayta yuborish (00:30)",
                  textColor: Color.fromRGBO(136, 136, 136, 1),
                ),
              ),
              Gap(16.h),
              AnimatedButton(
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RoutesName.homePage,
                    (route) => false,
                  );
                },
                button: PrimaryButton(title: "Davom etish"),
              ),
              Gap(16.h),
            ],
          ),
        ),
      ),
    );
  }
}

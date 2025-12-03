import 'package:blitz/components/buttons/animated_button.dart';
import 'package:blitz/components/buttons/primary_button.dart';
import 'package:blitz/config/navigators/navigators.dart';
import 'package:blitz/config/navigators/push_named_navigator.dart' hide pop;
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class DeleteWordsDialog extends StatelessWidget {
  const DeleteWordsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.bottomCenter,
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: 16.w,
      ).copyWith(bottom: 40.w),
      child: Container(
        padding: EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset("assets/svg_icons/red_delete.svg"),
            Gap(16.h),
            Text(
              "Tarixni tozalash",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color.fromRGBO(0, 0, 0, 1),
              ),
            ),
            Gap(4.h),
            Text(
              "Siz bu bilan barcha tarixni o’chirib yuborasiz rostan ham o’chirib yubormoqchimisiz",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
                color: Color.fromRGBO(136, 136, 136, 1),
              ),
              textAlign: TextAlign.center,
            ),
            Gap(24.h),
            Row(
              children: [
                Expanded(
                  child: AnimatedButton(
                    button: PrimaryButton(
                      title: "Ortga",
                      buttonColor: Color.fromRGBO(235, 235, 235, 1),
                      textColor: Color.fromRGBO(136, 136, 136, 1),
                    ),
                    onTap: () {
                      pop(context);
                    },
                  ),
                ),
                Gap(8.w),
                Expanded(
                  child: AnimatedButton(
                    button: PrimaryButton(
                      title: "O’chirish",
                      buttonColor: Color.fromRGBO(235, 41, 91, 1),
                    ),
                    onTap: () {
                      pop(context);
                      pushNamed(context, RoutesName.deleteWord);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

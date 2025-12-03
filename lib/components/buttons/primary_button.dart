import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.title,
    this.onTap,
    this.textColor,
    this.buttonColor,
    this.preIcon,
    this.showBorder = false,
    this.isMarginOff = true,
  });
  final String title;
  final String? preIcon;
  final Color? buttonColor;
  final Color? textColor;
  final bool showBorder;
  final Function()? onTap;
  final bool isMarginOff;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        margin: !isMarginOff ? EdgeInsets.symmetric(horizontal: 16.w) : null,
        height: 48.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: buttonColor ?? Color(0xff2529D8),
          border: showBorder
              ? Border.all(color: Color.fromRGBO(235, 239, 242, 1))
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (preIcon != null)
              Padding(
                padding: EdgeInsets.only(right: 10.w),
                child: Image.asset(preIcon!, width: 24.w, height: 24.w),
              ),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: textColor ?? Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

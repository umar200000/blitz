import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class PinPutPage extends StatelessWidget {
  final int checker;
  final TextEditingController textEditingController;
  final Function(String code) onChanged;

  const PinPutPage({
    super.key,
    required this.textEditingController,
    required this.checker,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Pinput(
          preFilledWidget: Text(
            '*',
            style: TextStyle(
              fontSize: 16,
              color: Color.fromRGBO(
                109,
                117,
                125,
                1,
              ), // yoki context.theme.greyText
              fontWeight: FontWeight.w600,
              height: 24 / 16,
            ),
          ),
          autofocus: true,
          onChanged: (code) {
            onChanged(code);
          },
          onCompleted: (code) {},
          // cursor: Container(
          //   width: 2.w,
          //   height: 25.w,
          //   color: context.theme.primary,
          // ),
          onTapOutside: (_) {
            FocusScope.of(context).unfocus();
          },
          controller: textEditingController,
          separatorBuilder: (index) {
            return SizedBox(width: index < 5 ? 8.w : 0);
          },
          length: 6,
          focusedPinTheme: PinTheme(
            textStyle: TextStyle(
              fontSize: 16,
              color: Color.fromRGBO(0, 0, 0, 1), // yoki context.theme.greyText
              fontWeight: FontWeight.w600,
              height: 24 / 16,
            ),
            width: 50.w,
            height: 64.h,

            decoration: BoxDecoration(
              color: Color.fromRGBO(248, 249, 250, 1),
              border: Border.all(
                color: Color.fromRGBO(37, 41, 216, 1),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          defaultPinTheme: PinTheme(
            textStyle: TextStyle(
              fontSize: 16,
              color: Color.fromRGBO(0, 0, 0, 1), // yoki context.theme.greyText
              fontWeight: FontWeight.w600,
              height: 24 / 16,
            ),
            width: 50.w,
            height: 64.h,
            decoration: BoxDecoration(
              color: Color.fromRGBO(248, 249, 250, 1),
              border: Border.all(
                color: checker == 1
                    ? Colors.red
                    : checker == 2
                    ? Colors.green
                    : Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
        ),
      ],
    );
  }
}

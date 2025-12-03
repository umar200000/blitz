import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class RegisterTextField extends StatelessWidget {
  const RegisterTextField({
    super.key,
    required this.textEditingController,
    required this.title,
    this.hint,
    this.suffixIcon,
    this.isHidden = false,
    this.isNumber = false,
    this.showPadding = false,
    this.suffixOnTap,
    this.checkNumber,
  });
  final String title;
  final String? hint;
  final TextEditingController textEditingController;
  final String? suffixIcon;
  final bool isNumber;
  final bool isHidden;
  final Function()? suffixOnTap;
  final Function()? checkNumber;
  final bool showPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showPadding) Gap(16.h),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Color.fromRGBO(136, 136, 136, 1),
            height: 24 / 14,
          ),
        ),
        Gap(4.h),
        SizedBox(
          height: 48.h,
          child: TextFormField(
            onChanged: isNumber
                ? (value) {
                    if (value.length == 1 || value.isEmpty) {
                      checkNumber!();
                    }
                  }
                : null,
            keyboardType: isNumber ? TextInputType.number : null,
            obscureText: isHidden,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Color.fromRGBO(0, 0, 0, 1),
              height: 24 / 16,
            ),
            onTapUpOutside: (_) {
              FocusScope.of(context).unfocus();
            },
            controller: textEditingController,
            inputFormatters: isNumber
                ? [
                    FilteringTextInputFormatter.digitsOnly,
                    UzbekPhoneFormatter(),
                  ]
                : null,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Color.fromRGBO(136, 136, 136, 1),
                height: 24 / 16,
              ),
              prefixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
              prefixIcon: isNumber
                  ? Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: Text(
                        "+998",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: textEditingController.text.isNotEmpty
                              ? Color.fromRGBO(0, 0, 0, 1)
                              : Color.fromRGBO(136, 136, 136, 1),
                          height: 24 / 16,
                        ),
                      ),
                    )
                  : null,
              filled: true,
              fillColor: Color.fromRGBO(248, 249, 250, 1),
              suffixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
              suffixIcon: suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: 15.w),
                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: suffixOnTap,
                        child: SvgPicture.asset(suffixIcon!),
                      ),
                    )
                  : null,
              contentPadding: EdgeInsets.only(left: 15.w),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.transparent),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class UzbekPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    // Limit 9 digits
    if (digits.length > 9) {
      digits = digits.substring(0, 9);
    }

    int oldCursor = newValue.selection.baseOffset;
    int nonDigitBeforeCursor = RegExp(
      r'\D',
    ).allMatches(newValue.text.substring(0, oldCursor)).length;

    int pureCursorIndex = oldCursor - nonDigitBeforeCursor;
    if (pureCursorIndex < 0) pureCursorIndex = 0;
    if (pureCursorIndex > digits.length) pureCursorIndex = digits.length;

    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) formatted += ' ';
      if (i == 5) formatted += ' ';
      if (i == 7) formatted += '-';
      formatted += digits[i];
    }

    int newCursor = pureCursorIndex;
    if (newCursor > 2) newCursor++;
    if (newCursor > 5) newCursor++;
    if (newCursor > 7) newCursor++;

    if (newCursor > formatted.length) {
      newCursor = formatted.length;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursor),
    );
  }
}

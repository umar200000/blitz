import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class ChatTextField extends StatelessWidget {
  const ChatTextField({
    super.key,
    required this.textEditingController,
    required this.onChange,
  });
  final TextEditingController textEditingController;
  final Function(String message) onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SizedBox(
        height: 53.h,
        width: double.infinity,
        child: TextFormField(
          onChanged: onChange,
          controller: textEditingController,
          cursorColor: Color.fromRGBO(0, 0, 0, 1),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color.fromRGBO(27, 31, 34, 1),
          ),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
            hintText: "Xabaringizni yozing",
            hintStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(136, 136, 136, 1),
            ),
            filled: true,
            fillColor: Color.fromRGBO(248, 249, 250, 1),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide(width: 0, color: Colors.transparent),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide(width: 0, color: Colors.transparent),
            ),
            suffixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),

            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 13.w),
              child: textEditingController.text.isEmpty
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset("assets/svg_icons/file_image.svg"),
                        Gap(10.w),
                        SvgPicture.asset("assets/svg_icons/audio_message.svg"),
                      ],
                    )
                  : SvgPicture.asset("assets/svg_icons/send.svg"),
            ),
          ),
        ),
      ),
    );
  }
}

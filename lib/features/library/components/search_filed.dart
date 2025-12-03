import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SearchFiled extends StatelessWidget {
  const SearchFiled({
    super.key,
    required this.textEditingController,
    required this.onChanged,
  });
  final TextEditingController textEditingController;
  final Function(String text) onChanged;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: TextFormField(
        onTapOutside: (_) {
          FocusScope.of(context).unfocus();
        },
        style: TextStyle(
          color: Color.fromRGBO(0, 0, 0, 1),
          fontWeight: FontWeight.w500,
        ),
        controller: textEditingController,
        onChanged: onChanged,
        cursorColor: Color.fromRGBO(37, 41, 216, 1),
        decoration: InputDecoration(
          prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 16.w, right: 5.w),
            child: SvgPicture.asset(
              "assets/svg_icons/search.svg",
              colorFilter: ColorFilter.mode(
                textEditingController.text.isEmpty
                    ? Color.fromRGBO(178, 177, 177, 1)
                    : Color.fromRGBO(0, 0, 0, 1),
                BlendMode.srcIn,
              ),
            ),
          ),
          contentPadding: EdgeInsets.zero,
          hintText: "Qidiruv",
          hintStyle: TextStyle(
            color: Color.fromRGBO(178, 177, 177, 1),
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          fillColor: Color.fromRGBO(243, 245, 247, 1),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }
}

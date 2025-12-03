import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HistoryWords extends StatelessWidget {
  const HistoryWords({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 26.w),
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 12.h),
            child: Row(
              children: [
                Expanded(
                  child: Text.rich(
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromRGBO(0, 0, 0, 1),
                    ),
                    TextSpan(
                      children: [
                        TextSpan(
                          text: index.isEven
                              ? "Wie geht es dir? – "
                              : "Bugun nimalar qilding? – ",
                        ),
                        TextSpan(
                          text: index.isEven
                              ? "Ahvoling qalay?"
                              : "Was hast du heute gemacht?",
                          style: TextStyle(
                            color: Color.fromRGBO(37, 41, 216, 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {},
                  child: SvgPicture.asset("assets/svg_icons/delete.svg"),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) =>
            Divider(height: 0, color: Color.fromRGBO(170, 170, 170, 0.3)),
        itemCount: 8,
      ),
    );
  }
}

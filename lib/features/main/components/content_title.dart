import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ContentTitle extends StatelessWidget {
  const ContentTitle({
    super.key,
    required this.title,
    this.onTap,
    this.changeAll = false,
  });
  final String title;
  final Function()? onTap;
  final bool changeAll;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: changeAll ? 20 : 16,
            fontWeight: FontWeight.w600,
            color: Color.fromRGBO(0, 0, 0, 1),
          ),
        ),

        if (onTap != null)
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: onTap!,
            child: SvgPicture.asset("assets/svg_icons/arrow_right.svg"),
          ),
      ],
    );
  }
}

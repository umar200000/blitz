import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../config/navigators/push_named_navigator.dart';
import '../../../router/routes_name.dart';

class IndicatorAndSkip extends StatelessWidget {
  const IndicatorAndSkip({super.key, required this.pageIndex});
  final int pageIndex;

  Widget indicatorBox({required int index}) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: pageIndex == index
          ? SvgPicture.asset("assets/svg_icons/active_indecator.svg")
          : SvgPicture.asset("assets/svg_icons/indecator.svg"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          for (int i = 0; i < 6; i++) indicatorBox(index: i),
          Spacer(),
          Text(
            "Uz",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 17,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          Gap(8.w),
          SvgPicture.asset("assets/svg_icons/arrow_down.svg"),
          Gap(24.w),
          GestureDetector(
            onTap: () {
              pushNamed(context, RoutesName.onlineOfflineStudent);
            },
            child: SvgPicture.asset("assets/svg_icons/skip_button.svg"),
          ),
        ],
      ),
    );
  }
}

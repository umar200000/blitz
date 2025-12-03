import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavigatorBar extends StatelessWidget {
  const BottomNavigatorBar({
    super.key,
    required this.pageIndex,
    required this.onTap,
  });
  final int pageIndex;
  final Function(int index) onTap;

  Widget bottomItem({
    required String icon,
    required String title,
    required int index,
  }) {
    bool isActive = index == pageIndex;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        onTap(index);
      },
      child: AnimatedSize(
        alignment: Alignment.centerLeft,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Container(
          height: 48.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: isActive
                ? Color.fromRGBO(37, 41, 216, 1)
                : Color.fromRGBO(248, 249, 250, 1),
            borderRadius: BorderRadius.circular(60.r),
            boxShadow: [
              BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.2), blurRadius: 11),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                icon,
                width: 22.w,
                height: 22.h,
                colorFilter: isActive
                    ? ColorFilter.mode(Colors.white, BlendMode.srcIn)
                    : null,
              ),
              if (isActive) SizedBox(width: 6.w),
              if (isActive)
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      height: 14 / 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 60.h,
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          bottomItem(
            title: "Asosiy",
            icon: "assets/svg_icons/home.svg",
            index: 0,
          ),
          bottomItem(
            title: "Kutubxona",
            icon: "assets/svg_icons/library.svg",
            index: 1,
          ),
          bottomItem(
            title: "Leaders",
            icon: "assets/svg_icons/leaders.svg",
            index: 2,
          ),
          bottomItem(
            title: "Chat",
            icon: "assets/svg_icons/message.svg",
            index: 3,
          ),
          bottomItem(
            title: "Profil",
            icon: "assets/svg_icons/profile.svg",
            index: 4,
          ),
        ],
      ),
    );
  }
}

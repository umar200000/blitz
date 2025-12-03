import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class ResultBox extends StatelessWidget {
  ResultBox({super.key});
  Widget getBox({
    required int number,
    required String imagePath,
    required String title,
    required String score,
    required String subTitle,
    required String icon,
  }) {
    return Stack(
      children: [
        Container(
          height: number == 3 ? 145.h : 160.h,
          decoration: BoxDecoration(
            color: number == 1 ? Color.fromRGBO(248, 249, 250, 1) : null,
            gradient: number != 1
                ? LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Color.fromRGBO(3, 137, 255, 1),
                      Color.fromRGBO(38, 42, 216, 1),
                    ],
                    stops: [0, 1],
                  )
                : null,
            borderRadius: BorderRadius.circular(16.r),
            border: number == 1
                ? Border.all(color: Color.fromRGBO(229, 228, 228, 1))
                : null,
          ),

          child: Stack(
            children: [
              if (number != 1)
                Positioned(
                  right: -12,
                  top: 29.h,
                  bottom: 20.h,
                  child: Image.asset(
                    "assets/images/vocabulary3.png",
                    fit: BoxFit.cover,
                  ),
                ),
              if (number == 1)
                Positioned(
                  left: -16.w,
                  top: 37.h,
                  bottom: 12.h,
                  child: Image.asset(
                    "assets/images/vocabulary2.png",
                    fit: BoxFit.cover,
                  ),
                ),
              Positioned(
                top: 0,
                bottom: 0,
                left: 16.w,
                right: 16.w,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(icon),
                    Gap(2.h),
                    Text(
                      title,
                      style: TextStyle(
                        color: number == 1
                            ? Color.fromRGBO(0, 0, 0, 1)
                            : Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      score,
                      style: TextStyle(
                        color: number == 1
                            ? Color.fromRGBO(0, 0, 0, 1)
                            : Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    Text(
                      subTitle,
                      style: TextStyle(
                        color: number == 1
                            ? Color.fromRGBO(170, 170, 170, 1)
                            : Color.fromRGBO(210, 210, 210, 1),
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    if (number != 3)
                      Padding(
                        padding: EdgeInsets.only(top: 2.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SvgPicture.asset(
                              "assets/svg_icons/arrow_right_box.svg",
                              colorFilter: ColorFilter.mode(
                                number == 1
                                    ? Color.fromRGBO(170, 170, 170, 1)
                                    : Color.fromRGBO(255, 255, 255, 0.6),
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Gap(8.h),
          Row(
            children: [
              Expanded(
                child: getBox(
                  number: 1,
                  imagePath: "assets/images/vocabulary4.png",
                  title: "Yangi so’zlar",
                  score: "0",
                  subTitle: "So’zlar",
                  icon: "assets/svg_icons/cap.svg",
                ),
              ),
              Gap(8.w),
              Expanded(
                child: getBox(
                  number: 2,
                  imagePath: "assets/images/vocabulary2.png",
                  title: "Takror so‘zlar",
                  score: "0",
                  subTitle: "So’zlar",
                  icon: "assets/svg_icons/word.svg",
                ),
              ),
            ],
          ),
          Gap(8.h),
          Row(
            children: [
              Expanded(
                child: getBox(
                  number: 3,
                  imagePath: "assets/images/vocabulary3.png",
                  title: "Jami ballaringiz",
                  score: "913",
                  subTitle: "Siz bugun 30 bal\nqo’shdingiz",
                  icon: "assets/svg_icons/score.svg",
                ),
              ),
              Gap(8.w),
              Expanded(
                child: getBox(
                  number: 3,
                  imagePath: "assets/images/vocabulary3.png",
                  title: "Filialllar bo’yicha\ndaraja",
                  score: "26",
                  subTitle: "Siz bugun 1 daraja\ntushdingiz",
                  icon: "assets/svg_icons/gold.svg",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

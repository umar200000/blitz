import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../content_title.dart';

class ProgressPercentIndicator extends StatelessWidget {
  const ProgressPercentIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          ContentTitle(title: "Vocabulary", onTap: () {}),

          Gap(24.h),
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16.r),
                child: Image.asset(
                  "assets/images/vocabulary1.png",
                  width: MediaQuery.of(context).size.width - 32.w,
                  height: 175.h,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                left: 16.w,
                right: 16.w,
                top: 0,
                bottom: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "O’rganilayotgan\nso’zlar",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "56%",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 48,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Jarayondagi so‘zlar",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: Color.fromRGBO(255, 255, 255, 0.5),
                          ),
                        ),
                      ],
                    ),
                    Transform.rotate(
                      angle: -3.14 / 2,
                      child: CircularPercentIndicator(
                        widgetIndicator: Padding(
                          padding: const EdgeInsets.all(39),
                          child: Container(
                            height: 11.w,
                            width: 11.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        radius: 45,
                        lineWidth: 4,
                        percent: 0.5, // 75% (0.0 dan 1.0 gacha)
                        center: Transform.rotate(
                          angle: 3.14 / 2,
                          child: Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 4,
                                color: Color.fromRGBO(6, 8, 114, 1),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "4",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromRGBO(170, 170, 170, 1),
                                  ),
                                ),
                                Text(
                                  "2700",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromRGBO(37, 41, 216, 1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        backgroundColor: Color.fromRGBO(224, 224, 224, 0.2),
                        progressColor: Color.fromRGBO(6, 8, 114, 1),
                        circularStrokeCap: CircularStrokeCap.round,
                        animation: true,
                        animationDuration: 1200,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

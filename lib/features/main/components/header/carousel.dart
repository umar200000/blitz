import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class Carousel extends StatelessWidget {
  const Carousel({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.endTitle,
    required this.title2,
  });
  final String image;
  final String title;
  final String title2;
  final String subtitle;
  final String endTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: Image.asset(
              "assets/images/banner.png",
              fit: BoxFit.cover,
              width: (MediaQuery.of(context).size.width - 8.w) * 0.92,
            ),
          ),
          Positioned(
            left: 16.w,
            top: 16.h,
            bottom: 16.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Gap(5.h),
                Text(
                  title2,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),

                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
                Spacer(),
                Text(
                  endTitle,
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

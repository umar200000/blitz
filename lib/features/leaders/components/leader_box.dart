import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class LeaderBox extends StatelessWidget {
  const LeaderBox({
    super.key,
    required this.image,
    required this.score,
    required this.name,
    required this.place,
  });
  final String image;
  final String name;
  final String score;
  final int place;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: place == 1 ? 80.w : 60.w,
              width: place == 1 ? 80.w : 60.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(
                  place == 1 ? 40.r : 30.r,
                ),
                border: Border.all(
                  color: Color.fromRGBO(37, 41, 216, 1),
                  width: 3,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(
                  place == 1 ? 40.r : 30.r,
                ),
                child: CachedNetworkImage(
                  imageUrl: image,
                  height: place == 1 ? 80.w : 60.w,
                  width: place == 1 ? 80.w : 60.w,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    direction: ShimmerDirection.ltr,
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      height: place == 1 ? 80.w : 60.w,
                      color: Colors.grey[300],
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
            if (place == 1)
              Positioned(
                right: 7.w,
                top: -6.h,
                child: SvgPicture.asset("assets/svg_icons/medal.svg"),
              ),
            Positioned(
              right: 0,
              left: 0,
              bottom: -9.w,
              child: Container(
                width: 18.w,
                height: 18.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(37, 41, 216, 1),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  place.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        Gap(10.h),
        Text(
          name,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color.fromRGBO(248, 249, 250, 1),
          ),
          textAlign: TextAlign.center,
        ),
        Gap(5.h),
        Stack(
          children: [
            SvgPicture.asset(
              place == 1
                  ? "assets/svg_icons/place_1.svg"
                  : place == 2
                  ? "assets/svg_icons/place_2.svg"
                  : "assets/svg_icons/place_3.svg",
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 0,
              child: Text(
                score,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

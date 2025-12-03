import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class StudentRatingInfo extends StatelessWidget {
  const StudentRatingInfo({
    super.key,
    required this.score,
    required this.name,
    required this.image,
    required this.placeNumber,
  });
  final String placeNumber;
  final String name;
  final String image;
  final String score;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
      ).copyWith(left: 8.w, right: 6.w),
      child: Row(
        children: [
          Text(
            placeNumber,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 16 / 12,
              color: Color.fromRGBO(0, 0, 0, 1),
            ),
          ),
          Gap(14.w),
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: CachedNetworkImage(
              imageUrl: image,
              height: 32.w,
              width: 32.w,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                direction: ShimmerDirection.ltr,
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: 32.w,
                  width: 32.w,
                  color: Colors.grey[300],
                ),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          Gap(8.w),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(0, 0, 0, 1),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Gap(8.w),
          Text(
            score,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              height: 16 / 14,
              color: Color.fromRGBO(37, 41, 216, 1),
            ),
          ),
        ],
      ),
    );
  }
}

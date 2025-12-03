import 'package:blitz/features/main/components/content_title.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class PodkastContent extends StatelessWidget {
  const PodkastContent({
    super.key,
    this.changeAll = false,
    this.title,
    this.goToPodkastTab,
    this.goToPodkast,
  });
  final bool changeAll;
  final String? title;
  final Function(int tapIndex)? goToPodkastTab;
  final Function()? goToPodkast;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: ContentTitle(
            title: title ?? "Podkastlar",
            onTap: () {
              if (goToPodkastTab != null) {
                goToPodkastTab!(2);
              }
              if (goToPodkast != null) {
                goToPodkast!();
              }
            },
            changeAll: changeAll,
          ),
        ),
        Gap(changeAll ? 16.h : 24.h),
        SizedBox(
          height: changeAll ? 155.h : 145.h,
          width: MediaQuery.of(context).size.width - 32.w,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: ListView.builder(
              padding: EdgeInsets.only(right: 8.w),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: SizedBox(
                    width: changeAll ? 109.w : 88.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: CachedNetworkImage(
                                imageUrl:
                                    "https://play-lh.googleusercontent.com/xw30gDuhfOyCeSGeIjtwPpY_wrOMp9WUJeeutU10QehCOdK6DnQ5uW8tnwBUQ54p-ao",
                                width: changeAll ? 109.w : 88.w,
                                height: changeAll ? 107.w : 88.w,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    Shimmer.fromColors(
                                      direction: ShimmerDirection.ltr,
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        height: changeAll ? 107.w : 88.w,
                                        color: Colors.grey[300],
                                      ),
                                    ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error),
                              ),
                            ),
                            SvgPicture.asset("assets/svg_icons/play_icon.svg"),
                          ],
                        ),
                        Gap(12.h),
                        Text(
                          "First week",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            overflow: TextOverflow.ellipsis,
                            color: Color.fromRGBO(170, 170, 170, 1),
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: 6,
            ),
          ),
        ),
      ],
    );
  }
}

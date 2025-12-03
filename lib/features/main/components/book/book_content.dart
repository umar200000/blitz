import 'package:blitz/features/main/components/content_title.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class BookContent extends StatelessWidget {
  const BookContent({
    super.key,
    this.title,
    this.goToBookTab,
    this.goToBookPage,
    this.changeAll = false,
  });
  final String? title;
  final Function(int tapIndex)? goToBookTab;
  final Function()? goToBookPage;
  final bool changeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: ContentTitle(
            changeAll: changeAll,
            title: title ?? "Kitoblar",
            onTap: () {
              if (goToBookTab != null) {
                goToBookTab!(1);
              }
              if (goToBookPage != null) {
                goToBookPage!();
              }
            },
          ),
        ),
        Gap(changeAll ? 16.h : 24.h),
        SizedBox(
          width: MediaQuery.of(context).size.width - 32.w,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: SizedBox(
              height: 270.h,
              child: ListView.builder(
                padding: EdgeInsets.only(right: 8.w),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: SizedBox(
                      width: 132.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16.r),
                            child: CachedNetworkImage(
                              imageUrl:
                                  "https://d2sofvawe08yqg.cloudfront.net/a1letslearngerman/s_hero2x?1753457094",
                              width: 132.w,
                              height: 180.h,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Shimmer.fromColors(
                                direction: ShimmerDirection.ltr,
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  height: 180.h,
                                  color: Colors.grey[300],
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                            ),
                          ),
                          Gap(8.h),
                          Text(
                            "Die Verwandlung",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              overflow: TextOverflow.ellipsis,
                              color: Color.fromRGBO(0, 0, 0, 1),
                            ),
                            maxLines: 1,
                          ),
                          Text(
                            "Bernhard Schlink tomonidan",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              height: 18 / 12,
                              overflow: TextOverflow.ellipsis,
                              color: Color.fromRGBO(170, 170, 170, 1),
                            ),
                            maxLines: 3,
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
        ),
      ],
    );
  }
}

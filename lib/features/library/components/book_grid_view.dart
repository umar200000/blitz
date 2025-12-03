import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class BookGridView extends StatelessWidget {
  const BookGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(16.r)),
      child: GridView.builder(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.w,
          crossAxisSpacing: 8.w,
          childAspectRatio:
              ((MediaQuery.of(context).size.width - 40.w) / 2) / 262.h,
        ),
        itemBuilder: (context, index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: CachedNetworkImage(
                  imageUrl:
                      "https://learngerman.vn/uploads/german-a1-books-for-beginners-2(1).jpg",
                  height: 229.h,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    direction: ShimmerDirection.ltr,
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(height: 229.h, color: Colors.grey[300]),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              Spacer(),
              Text(
                "Die Verwandlung",
                style: TextStyle(
                  overflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(170, 170, 170, 1),
                ),
              ),
            ],
          );
        },
        itemCount: 9,
      ),
    );
  }
}

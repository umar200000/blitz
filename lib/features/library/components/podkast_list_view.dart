import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class PodkastListView extends StatelessWidget {
  const PodkastListView({
    super.key,
    required this.playIndex,
    required this.playPodkast,
    required this.showAudio,
  });
  final int playIndex;
  final Function(int index) playPodkast;
  final Function(BuildContext context) showAudio;

  Widget listContent({
    required String image,
    required String title,
    required String time,
    required int index,
    required BuildContext context,
  }) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 8.h, left: 16.w, right: 16.w),
      child: GestureDetector(
        onTap: () {
          showAudio(context);
        },
        behavior: HitTestBehavior.translucent,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24.r),
              child: CachedNetworkImage(
                imageUrl: image,
                width: 48.w,
                height: 48.w,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  direction: ShimmerDirection.ltr,
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(height: 48.w, color: Colors.grey[300]),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            Gap(16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(0, 0, 0, 1),
                    ),
                  ),
                  Gap(3.h),
                  Text(
                    time,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(170, 170, 170, 1),
                    ),
                  ),
                ],
              ),
            ),
            if (playIndex == index)
              Lottie.asset(
                "assets/animation/wave file.json",
                width: 36,
                height: 36,
                fit: BoxFit.contain,
              ),
            Gap(16.w),
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                playPodkast(index);
              },
              child: Container(
                height: 28,
                width: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(243, 245, 247, 1),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  playIndex == index
                      ? "assets/svg_icons/pause.svg"
                      : "assets/svg_icons/play.svg",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => Divider(
        height: 0,
        color: Color.fromRGBO(170, 170, 170, 0.3),
        thickness: 0.3,
      ),
      padding: EdgeInsets.only(bottom: 10.h),
      itemBuilder: (context, index) {
        return listContent(
          context: context,
          title: "First week",
          index: index,
          image:
              "https://thumbs.dreamstime.com/b/microphone-blurred-background-close-up-shot-microphone-blurred-out-background-perfect-use-presentations-377273786.jpg",
          time: "2:30",
        );
      },
      itemCount: 18,
    );
  }
}

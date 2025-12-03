import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../content_title.dart';

class VideoContent extends StatelessWidget {
  const VideoContent({
    super.key,
    this.hideTitle = false,
    this.goToVideoTab,
    this.goToVideo,
  });
  final bool hideTitle;
  final Function(int tapIndex)? goToVideoTab;
  final Function()? goToVideo;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!hideTitle)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 8.h),
            child: ContentTitle(
              title: "Video",
              onTap: () {
                if (goToVideoTab != null) {
                  goToVideoTab!(0);
                }
                if (goToVideo != null) {
                  goToVideo!();
                }
              },
            ),
          ),
        Gap(16.h),
        SizedBox(
          width: MediaQuery.of(context).size.width - 32.w,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: SizedBox(
              height: 170.h,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: SizedBox(
                      width: 203.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16.r),
                                child: Image.asset(
                                  "assets/images/video_font_img.png",
                                  height: 110.h,
                                  width: 203.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SvgPicture.asset(
                                "assets/svg_icons/play_icon.svg",
                              ),
                            ],
                          ),
                          Gap(12.h),
                          Text(
                            "Guia de Publicidade em Podcasts",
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
        ),
      ],
    );
  }
}

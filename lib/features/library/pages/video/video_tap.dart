import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';

import '../../../main/components/video/video_content.dart';

class VideoTap extends StatelessWidget {
  const VideoTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VideoContent(
          hideTitle: true,
          goToVideo: () {
            pushNamed(context, RoutesName.videosPage);
          },
        ),
        VideoContent(
          hideTitle: true,
          goToVideo: () {
            pushNamed(context, RoutesName.videosPage);
          },
        ),
      ],
    );
  }
}

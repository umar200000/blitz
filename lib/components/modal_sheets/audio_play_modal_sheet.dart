import 'package:audioplayers/audioplayers.dart';
import 'package:blitz/static_variable/static_variable.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class AudioPlayModalSheet extends StatefulWidget {
  const AudioPlayModalSheet({super.key});

  @override
  State<AudioPlayModalSheet> createState() => _AudioPlayModalSheetState();
}

class _AudioPlayModalSheetState extends State<AudioPlayModalSheet> {
  final AudioPlayer audioPlayer = AudioPlayer();
  bool isPlaying = false;
  Duration currentPos = Duration.zero;
  Duration totalDuration = Duration.zero;
  bool isMuted = true;
  bool completedAudio = false;
  double playbackRate = 1.0; // boshlang'ich tezlik
  List<double> rates = [1.0, 1.5, 2.0]; // sikl bo‘ladigan tezliklar

  void changeSpeed() async {
    int currentIndex = rates.indexOf(playbackRate);
    int nextIndex = (currentIndex + 1) % rates.length;
    playbackRate = rates[nextIndex];

    await audioPlayer.setPlaybackRate(playbackRate);

    setState(() {}); // UI yangilash
  }

  @override
  void initState() {
    super.initState();

    /// 🎵 audio yuklash
    audioPlayer.setSource(
      AssetSource("audio/the-last-point-beat-electronic-digital-394291.mp3"),
    );

    /// 📌 Umumiy vaqtni olish
    audioPlayer.onDurationChanged.listen((duration) {
      if (mounted) {
        setState(() => totalDuration = duration);
      }
    });

    /// ⏱ hozirgi vaqtni olish
    audioPlayer.onPositionChanged.listen((position) {
      setState(() => currentPos = position);
    });

    // Player state listener
    audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          isPlaying = (state == PlayerState.playing);
          // Audio tugasa
          if (state == PlayerState.completed) {
            isPlaying = false;
            completedAudio = true;
          }
        });
      }
    });
  }

  Future<void> playPause() async {
    if (isPlaying) {
      // Pause qilish
      await audioPlayer.pause();
    } else {
      if ((totalDuration.inSeconds - currentPos.inSeconds) <= 0) {
        // Tugagandan keyin boshidan boshlash
        setState(() {
          currentPos = Duration.zero;
        });
        completedAudio = false;
        await audioPlayer.play(
          AssetSource(
            "audio/the-last-point-beat-electronic-digital-394291.mp3",
          ),
        );
      } else {
        // Play qilish
        await audioPlayer.resume();
      }
    }
  }

  /// 📍 Slider orqali seek qilish
  void seekAudio(double value) {
    final position = Duration(seconds: value.toInt());
    audioPlayer.seek(position);
  }

  /// 🕒 soddaroq time format
  String formatTime(Duration time) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(time.inMinutes.remainder(60));
    final seconds = twoDigits(time.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  void toggleMute() {
    setState(() {
      isMuted = !isMuted;
    });

    audioPlayer.setVolume(!isMuted ? 0.0 : 1.0);
  }

  void skipForward() {
    if ((totalDuration.inSeconds - currentPos.inSeconds) > 0) {
      final newPos = currentPos + Duration(seconds: 10);
      audioPlayer.seek(newPos < totalDuration ? newPos : totalDuration);
    }
  }

  void skipBackward() {
    if (!completedAudio) {
      final newPos = currentPos - Duration(seconds: 10);
      audioPlayer.seek(newPos > Duration.zero ? newPos : Duration.zero);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 10.h,
        bottom: 30.h,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset("assets/svg_icons/modal_sheet_line.svg"),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset("assets/svg_icons/close_sheet.svg"),
              ),
            ],
          ),
          Gap(32.h),

          // Rasm
          ClipRRect(
            borderRadius: BorderRadius.circular(40.r),
            child: CachedNetworkImage(
              imageUrl:
                  "https://blog.coursify.me/wp-content/uploads/2021/08/recording-audio-coursifyme.jpg",
              width: 80.w,
              height: 80.w,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                direction: ShimmerDirection.ltr,
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(height: 80.w, color: Colors.grey[300]),
              ),
              errorWidget: (context, url, error) => Container(
                height: 80.w,
                width: 80.w,
                color: Colors.grey[300],
                child: Icon(Icons.error),
              ),
            ),
          ),

          Gap(12.h),

          Text(
            "First week",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
              color: Color.fromRGBO(0, 0, 0, 1),
            ),
          ),

          Gap(2.h),

          Text(
            "Lorem Ipsum is simply\ndummy text of the",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
              color: Color.fromRGBO(136, 136, 136, 1),
            ),
            textAlign: TextAlign.center,
          ),

          Gap(32.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              thumbColor: Color.fromRGBO(37, 41, 216, 1), // thumb rangi
              thumbShape: RoundSliderThumbShape(
                enabledThumbRadius: 7.0, // thumb radiusi
              ),
              overlayShape: RoundSliderOverlayShape(
                overlayRadius: 12.0, // thumb bosilganda kattalashish radiusi
              ),
              trackHeight: 4.0, // track qalinligi
            ),
            child: Slider(
              inactiveColor: Color.fromRGBO(228, 228, 231, 1),
              padding: EdgeInsets.zero,
              activeColor: Color.fromRGBO(37, 41, 216, 1),
              min: 0,
              max: totalDuration.inSeconds.toDouble(),
              value: currentPos.inSeconds.toDouble().clamp(
                0,
                totalDuration.inSeconds.toDouble(),
              ),
              onChanged: (val) {
                audioPlayer.seek(Duration(seconds: val.toInt()));
              },
            ),
          ),

          Gap(6.h),

          /// 🕒 Vaqtlar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatTime(currentPos),
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(170, 170, 170, 1),
                ),
              ),
              Text(
                formatTime(totalDuration),
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(170, 170, 170, 1),
                ),
              ),
            ],
          ),
          Gap(10.h),
          Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  toggleMute();
                },
                child: Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(248, 249, 250, 1),
                  ),
                  child: SvgPicture.asset(
                    isMuted
                        ? "assets/svg_icons/turn_on.svg"
                        : "assets/svg_icons/turn_off.svg",
                  ),
                ),
              ),
              Spacer(),
              Gap(10.w),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: skipBackward,
                child: SvgPicture.asset(
                  "assets/svg_icons/go_left.svg",
                  colorFilter: ColorFilter.mode(
                    Color.fromRGBO(0, 0, 0, 1),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Spacer(),
              // Play/Pause tugma
              GestureDetector(
                onTap: playPause,
                child: Container(
                  padding: EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(37, 41, 216, 1),
                  ),
                  child: SvgPicture.asset(
                    isPlaying
                        ? "assets/svg_icons/pause.svg"
                        : "assets/svg_icons/play.svg",
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),

              Spacer(),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: skipForward,
                child: SvgPicture.asset(
                  "assets/svg_icons/go_right.svg",
                  colorFilter: ColorFilter.mode(
                    Color.fromRGBO(0, 0, 0, 1),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Spacer(),
              Gap(10.w),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: changeSpeed,
                child: Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(248, 249, 250, 1),
                  ),
                  child: Text(
                    "${playbackRate}x",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(0, 0, 0, 1),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Gap(appDefaultBottomPadding),
        ],
      ),
    );
  }
}

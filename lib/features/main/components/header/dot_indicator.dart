import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DotIndicator extends StatelessWidget {
  const DotIndicator({super.key, required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    // Expanding Dots
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: 4,
          effect: ExpandingDotsEffect(
            expansionFactor: 3.5,
            spacing: 2,
            activeDotColor: Color.fromRGBO(37, 41, 216, 1),
            dotColor: Color.fromRGBO(37, 41, 216, 0.15),
            dotWidth: 6,
            dotHeight: 6,
            radius: 3,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DegreeBox extends StatelessWidget {
  const DegreeBox({super.key, required this.studentIndex, required this.onTap});
  final Function(int index) onTap;
  final int studentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99.r),
        color: Color.fromRGBO(248, 249, 250, 1),
      ),
      child: Stack(
        children: [
          // 🔸 Animated background
          AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: studentIndex == 1
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              alignment: Alignment.center,
              height: 36.h,
              width: (MediaQuery.of(context).size.width - 40.w) / 2,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.2), blurRadius: 4),
                ],
              ),
            ),
          ),

          // 🔘 Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    onTap(1);
                  },
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: studentIndex == 1
                            ? Color.fromRGBO(0, 0, 0, 1)
                            : Color.fromRGBO(136, 136, 136, 1),
                        fontWeight: FontWeight.w500,
                        height: 16 / 14,
                      ),
                      child: const Text("Mening darajam"),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    onTap(2);
                  },
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: studentIndex == 2
                            ? Color.fromRGBO(0, 0, 0, 1)
                            : Color.fromRGBO(136, 136, 136, 1),
                        fontWeight: FontWeight.w500,
                        height: 16 / 14,
                      ),
                      child: const Text("Barcha darajalar"),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

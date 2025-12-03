import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentModeBox extends StatelessWidget {
  const StudentModeBox({
    super.key,
    required this.studentIndex,
    required this.onTap,
  });
  final Function(int index) onTap;
  final int studentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(60.r),
        color: Color.fromRGBO(243, 245, 247, 1),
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
              height: 33.h,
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
                            : Color.fromRGBO(170, 170, 170, 1),
                        fontWeight: FontWeight.w600,
                      ),
                      child: const Text("Online talaba"),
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
                            : Color.fromRGBO(170, 170, 170, 1),
                        fontWeight: FontWeight.w600,
                      ),
                      child: const Text("Offline talaba"),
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

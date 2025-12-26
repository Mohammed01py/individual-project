import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWorkoutCardWidget extends StatelessWidget {
  const ShimmerWorkoutCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Color.fromRGBO(22, 26, 29, 1), // 161A1D
      highlightColor: Color.fromRGBO(102, 7, 8, 0.3), // 660708 
      period: Duration(milliseconds: 1000),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color.fromRGBO(22, 26, 29, 1), // 161A1D
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color.fromRGBO(102, 7, 8, 0.3), // 660708 with opacity 0.3
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Shimmer image 
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Color.fromRGBO(11, 9, 10, 1), // 0B090A
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Color.fromRGBO(102, 7, 8, 0.5), // 660708
                  width: 1,
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shimmer title 
                  Container(
                    height: 16,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(11, 9, 10, 1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  SizedBox(height: 8),
                  // Shimmer exercise count 
                  Container(
                    height: 12,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(11, 9, 10, 1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16),
            // Shimmer arrow 
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Color.fromRGBO(11, 9, 10, 1),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

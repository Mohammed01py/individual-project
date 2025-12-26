import 'package:flutter/material.dart';

class WorkoutCardWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String exerciseCount;
  final VoidCallback onTap;

  const WorkoutCardWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.exerciseCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color.fromRGBO(22, 26, 29, 1), // 161A1D
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color.fromRGBO(102, 7, 8, 0.3), // 660708 with opacity
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // image container with actual image loading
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
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  imagePath,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // fallback icon if image doesn't load
                    return Icon(
                      Icons.fitness_center,
                      color: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
                      size: 30,
                    );
                  },
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    exerciseCount,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(186, 24, 27, 1), // BA181B
                    Color.fromRGBO(229, 56, 59, 1), // E5383B
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
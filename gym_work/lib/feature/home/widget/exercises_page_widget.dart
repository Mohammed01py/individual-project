import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ExercisesPageWidget extends StatelessWidget {
  const ExercisesPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.list,
            size: 80,
            color: Color.fromRGBO(229, 56, 59, 1), // E5383B
          ),
          SizedBox(height: 20),
          Text(
            'exercise_library'.tr(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
            ),
          ),
          SizedBox(height: 10),
          Text(
            'browse_all_exercises'.tr(),
            style: TextStyle(
              fontSize: 16,
              color: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
            ),
          ),
        ],
      ),
    );
  }
}

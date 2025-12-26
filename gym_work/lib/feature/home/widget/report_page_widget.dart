import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ReportPageWidget extends StatelessWidget {
  const ReportPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bar_chart,
            size: 80,
            color: Color.fromRGBO(229, 56, 59, 1), // E5383B
          ),
          SizedBox(height: 20),
          Text(
            'progress_report'.tr(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
            ),
          ),
          SizedBox(height: 10),
          Text(
            'track_fitness_journey'.tr(),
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

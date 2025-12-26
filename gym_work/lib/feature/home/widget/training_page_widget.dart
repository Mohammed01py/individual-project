import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gym_work/feature/home/widget/shimmer_workout_card_widget.dart';
import 'package:gym_work/feature/home/widget/workout_card_widget.dart';

class TrainingPageWidget extends StatefulWidget {
  const TrainingPageWidget({super.key});

  @override
  State<TrainingPageWidget> createState() => _TrainingPageState();
}

class _TrainingPageState extends State<TrainingPageWidget> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate loading for 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // "body info" banner
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromRGBO(102, 7, 8, 1), // 660708
                  Color.fromRGBO(164, 22, 26, 1), // A4161A
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Text('⚠️', style: TextStyle(fontSize: 24)),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'set_up_body_info'.tr(),
                        style: TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Color.fromRGBO(22, 26, 29, 1), // 161A1D
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: Color.fromRGBO(102, 7, 8, 0.3), // 660708 with opacity 0.3
                              width: 1,
                            ),
                          ),
                          title: Text(
                            'Sign-in Required',
                            style: TextStyle(
                              color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Text(
                            'You need to sign-in first',
                            style: TextStyle(
                              color: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
                              fontSize: 16,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text(
                                'OK',
                                style: TextStyle(
                                  color: Color.fromRGBO(229, 56, 59, 1), // E5383B
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromRGBO(229, 56, 59, 1), // E5383B
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  ),
                  child: Text(
                    'go'.tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          // Workout cards with shimmer loading (I called it as a package)
          if (isLoading) ...[
            ShimmerWorkoutCardWidget(),
            SizedBox(height: 12),
            ShimmerWorkoutCardWidget(),
            SizedBox(height: 12),
            ShimmerWorkoutCardWidget(),
            SizedBox(height: 12),
            ShimmerWorkoutCardWidget(),
            SizedBox(height: 12),
            ShimmerWorkoutCardWidget(),
            SizedBox(height: 12),
            ShimmerWorkoutCardWidget(),
          ] else ...[
            // Actual workout cards (Without shimmer)
            WorkoutCardWidget(
              imagePath: 'assets/images/full_body.png',
              title: 'full_body_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '7'}),
              onTap: () {},
            ),
            SizedBox(height: 12),

            WorkoutCardWidget(
              imagePath: 'assets/images/hand.png',
              title: 'hand_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '6'}),
              onTap: () {},
            ),
            SizedBox(height: 12),

            WorkoutCardWidget(
              imagePath: 'assets/images/chest.png',
              title: 'chest_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '5'}),
              onTap: () {},
            ),
            SizedBox(height: 12),

            WorkoutCardWidget(
              imagePath: 'assets/images/abs.png',
              title: 'abs_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '8'}),
              onTap: () {},
            ),
            SizedBox(height: 12),

            WorkoutCardWidget(
              imagePath: 'assets/images/leg.png',
              title: 'leg_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '9'}),
              onTap: () {},
            ),
            SizedBox(height: 12),

            WorkoutCardWidget(
              imagePath: 'assets/images/back.png',
              title: 'back_workout'.tr(),
              exerciseCount: 'exercises_count'.tr(namedArgs: {'count': '11'}),
              onTap: () {},
            ),
          ],
        ],
      ),
    );
  }
}
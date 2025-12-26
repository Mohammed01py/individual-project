import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:gym_work/feature/home/widget/custom_drawer_widget.dart';
import 'package:gym_work/feature/home/widget/custom_page_widget.dart';
import 'package:gym_work/feature/home/widget/exercises_page_widget.dart';
import 'package:gym_work/feature/home/widget/report_page_widget.dart';
import 'package:gym_work/feature/home/widget/training_page_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  // index 0 is Trainign page
  int selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // pages for navigation
  final List<Widget> pages = [
    TrainingPageWidget(),
    CustomPageWidget(),
    ExercisesPageWidget(),
    ReportPageWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Color.fromRGBO(11, 9, 10, 1), // 0B090A 
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            color: Color.fromRGBO(22, 26, 29, 1), // 161A1D 
            border: Border(
              bottom: BorderSide(
                color: Color.fromRGBO(102, 7, 8, 0.3), // 660708 with opacity 0.3
                width: 1,
              ),
            ),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              selectedIndex == 0
                  ? 'gym_workout'.tr()
                  : selectedIndex == 1
                  ? 'custom'.tr()
                  : selectedIndex == 2
                  ? 'exercises'.tr()
                  : 'report'.tr(),
              style: TextStyle(
                color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: Text('👑', style: TextStyle(fontSize: 24)),
                onPressed: () {},
              ),
              Container(
                margin: EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    _scaffoldKey.currentState?.openEndDrawer();
                  },
                  child: CircleAvatar(
                    backgroundColor: Color.fromRGBO(186, 24, 27, 1), // BA181B
                    child: Icon(Icons.person, color: Colors.white, size: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      endDrawer: CustomDrawerWidget(),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color.fromRGBO(22, 26, 29, 1), // 161A1D
        selectedItemColor: Color.fromRGBO(229, 56, 59, 1), // E5383B
        unselectedItemColor: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'training'.tr(),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: 'custom'.tr()),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'exercises'.tr()),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'report'.tr()),
        ],
      ),
    );
  }
}
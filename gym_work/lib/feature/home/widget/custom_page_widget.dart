import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomPageWidget extends StatelessWidget {
  const CustomPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.edit,
            size: 80,
            color: Color.fromRGBO(229, 56, 59, 1), // E5383B
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ), 
            alignment: Alignment.center,
            child: Text(
              'create_first_custom_workout'.tr(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'set_up_unique_routine'.tr(),
            style: TextStyle(
              fontSize: 16,
              color: Color.fromRGBO(177, 167, 166, 1), // B1A7A6
            ),
          ),
          SizedBox(height: 40),
          
          // Button Area
          ElevatedButton(
            onPressed: () {},
            style:
                ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  elevation: 10, 
                  shadowColor: Colors.black54,
                  splashFactory: InkRipple.splashFactory, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ).copyWith(
                  // Override "pressed" state
                  elevation: WidgetStateProperty.resolveWith<double>((
                    states,
                  ) {
                    if (states.contains(WidgetState.pressed)) {
                      return 2; // Lower elevation when pressed
                    }
                    return 10; // Normal elevation (does not work probley but at least it shows that you press something)
                  }),
                ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(102, 7, 8, 1),
                    Color.fromRGBO(164, 22, 26, 1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
              child: Text(
                'start'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

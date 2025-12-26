import 'package:flutter/material.dart';

class LanguageOptionWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageOptionWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color.fromRGBO(22, 26, 29, 1), // 161A1D
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? Color.fromRGBO(229, 56, 59, 1) // E5383B 
                : Color.fromRGBO(102, 7, 8, 0.3), // 660708 with opacity
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color.fromRGBO(229, 56, 59, 0.1), // E5383B with opacity 0.1
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.language,
                color: Color.fromRGBO(229, 56, 59, 1), // E5383B
                size: 20,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 243, 244, 1), // F5F3F4
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: Color.fromRGBO(229, 56, 59, 1), // E5383B
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}

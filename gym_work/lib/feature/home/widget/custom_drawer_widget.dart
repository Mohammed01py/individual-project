import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gym_work/feature/home/widget/drawer_menu_item_widget.dart';
import 'package:gym_work/feature/home/widget/language_option_widget.dart';

class CustomDrawerWidget extends StatefulWidget {
  const CustomDrawerWidget({super.key});

  @override
  State<CustomDrawerWidget> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawerWidget> {
  bool showLanguageOptions = false;
  String selectedLanguage = 'en'; 

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    selectedLanguage = context.locale.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Color.fromRGBO(11, 9, 10, 1), // 0B090A
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 20),
              
              if (!showLanguageOptions) ...[
                // Main menu items
                SizedBox(height: 40),
                DrawerMenuItemWidget(
                  icon: Icons.person,
                  title: 'my_profile'.tr(),
                  onTap: () {},
                ),
                SizedBox(height: 12),
                
                DrawerMenuItemWidget(
                  icon: Icons.settings,
                  title: 'general_settings'.tr(),
                  onTap: () {},
                ),
                SizedBox(height: 12),
                
                DrawerMenuItemWidget(
                  icon: Icons.language,
                  title: 'language'.tr(),
                  onTap: () {
                    setState(() {
                      showLanguageOptions = true;
                    });
                  },
                ),
                SizedBox(height: 12),
                
                DrawerMenuItemWidget(
                  icon: Icons.star_outline,
                  title: 'rate_us'.tr(),
                  onTap: () {},
                ),
                SizedBox(height: 12),
                
                DrawerMenuItemWidget(
                  icon: Icons.feedback_outlined,
                  title: 'feedback'.tr(),
                  onTap: () {},
                ),
                SizedBox(height: 12),
                
                DrawerMenuItemWidget(
                  icon: Icons.privacy_tip_outlined,
                  title: 'privacy_policy'.tr(),
                  onTap: () {},
                ),
              ] else ...[
                // Language selection screen
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          showLanguageOptions = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(22, 26, 29, 1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: Color.fromRGBO(245, 243, 244, 1),
                          size: 20,
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'language'.tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(245, 243, 244, 1),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                
                LanguageOptionWidget(
                  title: 'english'.tr(),
                  isSelected: selectedLanguage == 'en',
                  onTap: () async {
                    setState(() {
                      selectedLanguage = 'en';
                    });
                    await context.setLocale(Locale('en'));
                  },
                ),
                SizedBox(height: 12),
                
                LanguageOptionWidget(
                  title: 'arabic'.tr(),
                  isSelected: selectedLanguage == 'ar',
                  onTap: () async {
                    setState(() {
                      selectedLanguage = 'ar';
                    });
                    await context.setLocale(Locale('ar'));
                  },
                ),
              ],
              
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
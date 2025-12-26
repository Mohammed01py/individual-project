# 💪 Gym Work App 🏋️‍♂️

## Overview
Gym Work App is a Flutter-based mobile fitness application designed to provide an interactive and comprehensive workout management experience. The app features a modern dark-themed UI with robust navigation, localization support, and engaging fitness tracking capabilities. Design includes functional components for workout planning, exercise management, and progress reporting.

## Design Prototype
The application follows a dark material design approach with a striking red accent theme and user-friendly components. It includes interactive widgets, smooth transitions, shimmer loading effects, and responsive layouts, ensuring an engaging fitness management experience.

## Output
App Interface:

https://github.com/user-attachments/assets/355babe0-d21f-4933-9d68-8b1c4a6183af

The app that I have mimicked was "Gym Workout":

<img width="1080" height="2460" alt="Image" src="https://github.com/user-attachments/assets/026f40de-be9f-47fd-b5c0-c4db7c4b7c53" />

<img width="1080" height="2460" alt="Image" src="https://github.com/user-attachments/assets/51990618-34b6-4f59-a0d1-3e70538363e5" />

<img width="1080" height="2460" alt="Image" src="https://github.com/user-attachments/assets/47f8fb09-f4ed-4ad2-bd2b-44c6c86daa6e" />


## Features ✨
- 🚀 **Custom Splash Screen**: Beautiful animated splash screen with gym branding, logo, and smooth transitions with auto-navigation to main app.
- 🌐 **Localization Support**: Multi-language support (English/Arabic) with easy_localization package for international accessibility.
- 💪 **Training Management**: Comprehensive workout planning interface with training page widget for exercise routines.
- ✏️ **Custom Workouts**: Personalized workout creation system allowing users to design their own fitness routines (GUI, not workable).
- 🎯 **Navigation System**: Bottom navigation bar with 4 main sections (Training, Custom, Exercises, Report) for seamless app navigation.
- ✨ **Shimmer Effects**: Loading animations using shimmer package for enhanced user experience during data loading states.
- 📱 **Responsive Design**: Optimized dark theme with custom color palette for various screen sizes and material components.

## Tech Stack 🛠️
- Flutter framework for cross-platform mobile development
- Dart programming language
- Material Design components for UI elements with dark theme customization
- Asset management for images, translations, and branding
- Custom widgets for modular design architecture
- Navigation and routing system with bottom navigation
- State management with StatefulWidget

## External Packages Used 📦
- **Package 1**: `shimmer: ^3.0.0` - For beautiful loading animations and skeleton screens
- **Package 2**: `easy_localization: ^3.0.8` - For internationalization and multi-language support
- Additional packages:
  - `cupertino_icons: ^1.0.8` - iOS style icons


## Internal Packages Used 📦
- `flutter/material.dart` - For Material Design components and dark theme
- `flutter/services.dart` - For system UI customization and device integration
- `easy_localization/easy_localization.dart` - For localization functionality
- Custom widgets:
  - **CustomDrawerWidget**: Profile drawer navigation component
  - **CustomPageWidget**: Custom workout creation interface
  - **TrainingPageWidget**: Main workout training display
  - **ExercisesPageWidget**: Exercise database and listing
  - **ReportPageWidget**: Progress tracking and analytics

## Installation 🚀
1. Make sure you have Flutter SDK installed on your system. Check using `flutter --version` in your Terminal/CMD. If not installed, follow the instructions at https://flutter.dev/docs/get-started/install
2. Clone this repository:
```bash
git clone https://github.com/Camp-management/individual-project-Mohammed01py.git
```
3. Navigate to the project directory:
```bash
cd individual-project-Mohammed01py
```
4. Get dependencies:
```bash
flutter pub get
```
5. Run the application:
```bash
flutter run
```

## Folder Structure 📂
```
gym_work/
├── lib/
│   ├── main.dart                    # Application entry point
│   └── feature/
│       ├── home/                    # Home feature module
│       │   ├── screen/              # App screens
│       │   │   └── home_screen.dart          # Main navigation screen
│       │   └── widget/              # Custom reusable widgets
│       │       ├── custom_drawer_widget.dart
│       │       ├── custom_page_widget.dart
│       │       ├── drawer_menu_item_widget.dart
│       │       ├── exercises_page_widget.dart
│       │       ├── language_option_widget.dart
│       │       ├── report_page_widget.dart
│       │       ├── shimmer_workout_card_widget.dart
│       │       ├── training_page_widget.dart
│       │       └── workout_card_widget.dart
│       └── navigation/              # Navigation components
│           └── screen/
│               └── splash_screen.dart        # Custom splash screen
├── assets/                          # App assets
│   ├── images/                      # Images and branding assets
│   │   ├── gym_logo.png            # Main logo
│   │   ├── gym_work_title.png      # App title branding
│   │   ├── abs.png                 # Exercise category images
│   │   ├── back.png
│   │   ├── chest.png
│   │   ├── full_body.png
│   │   ├── hand.png
│   │   └── leg.png
│   └── translations/               # Localization files
│       ├── en-US.json             # English translations
│       └── ar-SA.json             # Arabic translations
├── pubspec.yaml                    # Project dependencies
└── README.md                       # This file
```

## How It Works 🔍
Gym Work App provides a comprehensive fitness management platform with the following key functionalities:

- **Custom Splash Screen**: Users are greeted with an attractive animated splash screen featuring the gym logo, title branding, and background color with automatic navigation to the main app.
- **Main Navigation**: Bottom navigation bar with 4 core sections (Training, Custom, Exercises, Report) using BottomNavigationBar widget for seamless user experience.
- **Training Management**: Comprehensive workout planning with training page widget displaying workout routines and progress tracking (GUI only).
- **Localization**: Multi-language support with easy_localization package supporting English and Arabic languages with .tr() translation methods.
- **Shimmer Loading**: Beautiful loading animations using shimmer package for enhanced UX during data loading and API calls.
- **Alert Dialogs**: Interactive confirmation dialogs and notifications for user actions and important information display.

The app uses Flutter's widget system with dark theme customization to create responsive and visually appealing user interfaces optimized for fitness tracking experiences.

## Color Palette 🎨
The app uses a custom dark theme with the following color scheme:
- **Background**: `#0B090A` - Deep dark background
- **Surface**: `#161A1D` - Card and component backgrounds  
- **Primary**: `#BA181B` - Profile avatars and accents
- **Secondary**: `#E5383B` - Selected items and highlights
- **Text Primary**: `#F5F3F4` - Main text color
- **Text Secondary**: `#B1A7A6` - Subtitle and unselected text
- **Border**: `#660708` - Subtle borders with opacity

## Usage Examples 💪
- Launch the app and experience the animated splash screen with gym branding
- Navigate between Training, Custom, Exercises, and Report sections using bottom navigation
- Access profile settings and language options through the end drawer (CustomDrawerWidget)
- View detailed analytics and reports with interactive charts and progress tracking
- Switch between English and Arabic languages seamlessly with localization support

## Widget Components 🔧
This project successfully implements Flutter's core widgets:
- **BottomNavigationBar**: 4-tab navigation system for main app sections
- **Drawer Widget**: Custom end drawer (CustomDrawerWidget) for profile and settings access
- **AlertDialog**: Interactive dialogs for confirmations and user notifications
- **Shimmer Effects**: Loading animations for enhanced user experience during data fetching
- **Splash Screen**: Custom animated splash with auto-navigation functionality
- **Localization**: Multi-language support with easy_localization package integration

## Design Reference 🎨
The UI design is based on modern fitness app specifications with reference to:
- Dark theme material design principles
- Fitness and workout management app patterns
- Intuitive navigation and user experience standards
- Professional gym branding and visual identity

## Contributing 🤝
Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit a pull request.

## Project Requirements ✅
This project successfully implements:
- ✅ Smooth navigation system with BottomNavigationBar, (1)
- ✅ and Drawer Widget (2)
- ✅ Custom Splash Screen with animations and auto-navigation (3)
- ✅ Localization support with easy_localization package (English/Arabic) (4)
- ✅ Shimmer loading effects for enhanced user experience (5)
- ✅ AlertDialog integration for user interactions (6)
- ✅ Clean code principles with modular widget architecture
- ✅ Well-documented README with comprehensive feature overview
- ✅ 2 External packages as required (7)
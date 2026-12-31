TaskMate - Student Task Manager

Course: Smartphone Programming (First Semester 2026/2027)
Institution: Middle East University (MEU) - Faculty of Information Technology
Instructor: Dr. Israa Al Badarneh

Team Members:
- Abdallah Melhem (202311453)
- Esam Kalaldeh (202310420)

Overview:
TaskMate is an Android student task management application built with Flutter, Dart, Firebase Authentication (Email/Password), and Cloud Firestore.

Features:
- User registration, login, logout, and persistent session state
- Personalized dashboard with total, completed, and pending task counts plus upcoming deadlines
- Create, view, edit, delete (with confirmation dialog), and complete/pending toggle for tasks
- Categories: Assignment, Exam, Project, Personal
- Priorities: Low, Medium, High
- Search by title, filter by category and completion status, and sort by deadline or priority
- Profile screen showing full name, email, member-since date, and logout
- Cloud Firestore Security Rules enforcing per-user data isolation

Project Structure:
- lib/                                 Flutter Dart source code and firebase_options.dart
- assets/images/taskmate_logo.png      Local app logo asset
- android/                             Android project configuration
- test/widget_test.dart                Unit tests for TaskModel and UserModel
- Documentation/                       Project documentation PDFs (Overview, SRS, Database Design, Technical Explanation, Development and Testing)
- firestore.rules                      Cloud Firestore security rules
- firebase.json / .firebaserc          Firebase configuration
- Teams_submission_SP_Completed.docx   University team registration form

Technologies:
- Flutter 3.27.1 (Dart 3.6.0)
- Firebase Core, Firebase Authentication, Cloud Firestore
- Gradle 8.7, AGP 8.6.0, Kotlin 2.4.0, compileSdk 35, minSdk 24, JDK 17

How to Run:
1. Open this folder in Android Studio or a terminal.
2. Run: flutter pub get
3. Run: flutter analyze
4. Run: flutter test
5. Connect an Android emulator or device and run: flutter run
6. To build the debug APK locally: flutter build apk --debug

Note:
The compiled debug APK (app-debug.apk, ~186 MB) is excluded from this repository because it exceeds GitHub's 100 MB file size limit. Build it locally using step 6 above.

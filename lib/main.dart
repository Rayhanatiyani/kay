import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_page.dart';
import 'main_nav_page.dart';
import 'controllers/auth_controller.dart';
import 'controllers/leaves_controller.dart';
import 'controllers/missions_controller.dart';
import 'controllers/loans_controller.dart';
import 'controllers/payroll_controller.dart';
import 'controllers/exit_requests_controller.dart';
import 'controllers/complaints_controller.dart';
import 'controllers/personal_info_controller.dart';
import 'controllers/planning_controller.dart';

void main() {
  Get.put(AuthController());
  Get.put(LeavesController());
  Get.put(MissionsController());
  Get.put(LoansController());
  Get.put(PayrollController());
  Get.put(ExitRequestsController());
  Get.put(ComplaintsController());
  Get.put(PersonalInfoController());
  Get.put(PlanningController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'HR Perfect',
      theme: ThemeData(
        primaryColor: const Color(0xFF6C5CE7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C5CE7),
          primary: const Color(0xFF6C5CE7),
          secondary: const Color(0xFFFF6B9A),
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.transparent,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C5CE7),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          hintStyle: const TextStyle(color: Colors.black54),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF6C5CE7),
          contentTextStyle: TextStyle(color: Colors.white),
        ),
      ),
      home: const LoginPage(),
      getPages: [
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/main', page: () => const MainNavPage()),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';
import 'dashboard_page.dart';
import 'pages/history_page.dart';
import 'pages/profile_page.dart';

class MainNavPage extends StatelessWidget {
  const MainNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final RxInt selectedIndex = 0.obs;

    final pages = [
      const DashboardPage(),
      HistoryPage(),
      const ProfilePage(),
    ];

    final titles = ['Dashboard', 'History', 'Profile'];
    final icons = [Icons.home_rounded, Icons.history, Icons.person_rounded];

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 250, 250, 250),
          elevation: 0,
          title: Text(
            titles[selectedIndex.value],
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          actions: selectedIndex.value == 0
              ? [
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          authController.logout();
                        },
                        child: Row(
                          children: [
                            const Icon(Icons.logout, size: 18),
                            const SizedBox(width: 4),
                            const Text('Logout'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]
              : null,
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: pages[selectedIndex.value],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: selectedIndex.value,
            onTap: (index) {
              selectedIndex.value = index;
            },
            backgroundColor: const Color.fromARGB(255, 235, 221, 227),
            selectedItemColor: const Color.fromARGB(255, 98, 18, 63),
            unselectedItemColor: const Color.fromARGB(255, 96, 68, 85),
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            items: List.generate(
              3,
              (index) => BottomNavigationBarItem(
                icon: AnimatedScale(
                  scale: selectedIndex.value == index ? 1.2 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(icons[index]),
                ),
                label: titles[index],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

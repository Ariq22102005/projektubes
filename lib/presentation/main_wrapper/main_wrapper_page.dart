import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';
import '../dashboard/dashboard_page.dart';
import '../missions/mission_list/mission_list_page.dart';
import '../external/external_list/external_list_page.dart';
import '../profile/profile_page.dart';
import '../profile/profile_controller.dart';

class MainWrapperPage extends StatefulWidget {
  const MainWrapperPage({super.key});

  @override
  State<MainWrapperPage> createState() => _MainWrapperPageState();
}

class _MainWrapperPageState extends State<MainWrapperPage> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Get.put(ProfileController());
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardPage(),
      const MissionListPage(),
      const ExternalListPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: pages[currentIndex],

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),

        child: Row(
          children: [
            _buildNavItem(
              context,
              icon: Icons.home_rounded,
              label: "Home",
              index: 0,
            ),

            _buildNavItem(
              context,
              icon: Icons.task_alt_rounded,
              label: "Tugas",
              index: 1,
            ),

            _buildNavItem(
              context,
              icon: Icons.link_rounded,
              label: "Links",
              index: 2,
            ),

            _buildNavItem(
              context,
              icon: Icons.person_rounded,
              label: "Profile",
              index: 3,
            ),
          ], 
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => currentIndex = index),

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,

          margin: const EdgeInsets.symmetric(horizontal: 4),

          padding: const EdgeInsets.symmetric(
            vertical: 12,
          ),

          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary
                : Colors.transparent,

            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color: isActive
                    ? Colors.white
                    : AppColors.textSecondary(context),
              ),

              const SizedBox(height: 4),

              Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isActive
                      ? Colors.white
                      : AppColors.textSecondary(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
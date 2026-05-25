import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';
import '../../presentation/profile/profile_controller.dart';
import '../../presentation/missions/mission_list/mission_list_controller.dart';
import 'widgets/xp_progress_bar.dart';
import '../missions/mission_detail/mission_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController());
    final missionController = Get.put(MissionListController());

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              Text(
                "AcademiX",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 30),

              // ── Player Card ─────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.card(context),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: AppColors.border(context)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Header ───────────────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // LEFT
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(
                                  () => Text(
                                    "LEVEL ${profileController.level.value}",
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Obx(
                                  () => Text(
                                    _getLevelTitle(
                                      profileController.level.value,
                                    ),
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textColor(context),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Obx(
                                  () => Text(
                                    profileController.displayName.value.isEmpty
                                        ? "Student"
                                        : profileController.displayName.value,
                                    style: TextStyle(
                                      color: AppColors.textSecondary(context),
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // RIGHT AVATAR
                            Obx(
                              () => Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primary.withValues(alpha: 0.8),
                                      AppColors.primary,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  border: Border.all(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.3,
                                    ),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.3,
                                      ),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: SizedBox.expand(
                                    child: Image.asset(
                                      profileController.selectedAvatar.value,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        // ── XP BAR ──────────────────────
                        Obx(
                          () => XpProgressBar(
                            value:
                                profileController.xp.value /
                                profileController.xpToNextLevel,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${profileController.xp.value} / ${profileController.xpToNextLevel} XP",
                                style: TextStyle(
                                  color: AppColors.textSecondary(context),
                                ),
                              ),
                              Text(
                                "${(profileController.progress * 100).toInt()}%",
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ── Statistics ─────────────────────────
              Text(
                "Statistics",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => _buildStatCard(
                        context,
                        icon: Icons.task_alt,
                        title: "Missions",
                        value: "${missionController.missions.length}",
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Obx(
                      () => _buildStatCard(
                        context,
                        icon: Icons.local_fire_department,
                        title: "Level",
                        value: "${profileController.level.value}",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ── Priority Missions ──────────────────
              Text(
                "Priority Missions",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 20),

              Obx(() {
                if (missionController.missions.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: AppColors.card(context),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            color: AppColors.success,
                            size: 48,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "All missions done! 🎉",
                            style: TextStyle(
                              color: AppColors.textSecondary(context),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: missionController.missions
                      .take(3)
                      .map(
                        (mission) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => MissionDetailPage(mission: mission));
                            },
                            child: _buildMissionCard(
                              context,
                              title: mission.title,
                              xp: mission.xp,
                              deadline: mission.deadline.toString(),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  String _getLevelTitle(int level) {
    if (level < 5) return "Beginner";
    if (level < 10) return "Scholar";
    if (level < 15) return "Elite Student";
    if (level < 20) return "Academic Master";
    return "Legend";
  }

  // ── Stat Card ───────────────────────────────────────
  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 30),
          const SizedBox(height: 20),
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(color: AppColors.textSecondary(context)),
          ),
        ],
      ),
    );
  }

  // ── Mission Card ────────────────────────────────────
  Widget _buildMissionCard(
    BuildContext context, {
    required String title,
    required String xp,
    required String deadline,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor(context),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  deadline,
                  style: TextStyle(color: AppColors.textSecondary(context)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            xp,
            style: const TextStyle(
              color: AppColors.success,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

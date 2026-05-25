import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/mission_model.dart';
import '../../profile/profile_controller.dart';
import '../mission_list/mission_list_controller.dart';

class MissionDetailPage extends StatelessWidget {
  final MissionModel mission;

  const MissionDetailPage({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.find<ProfileController>();
    final missionController = Get.find<MissionListController>();

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top Bar ────────────────────────────
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.card(context),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        color: AppColors.textColor(context),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(mission.category).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      mission.category.label,
                      style: TextStyle(
                        color: _getCategoryColor(mission.category),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ── Header Card ────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.card(context),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: AppColors.border(context),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          mission.category.icon,
                          style: const TextStyle(fontSize: 70),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          mission.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textColor(context),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          mission.matkul,
                          style: TextStyle(
                            color: AppColors.textSecondary(context),
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.success.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            mission.xp,
                            style: const TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ── Mission Info ───────────────────────
              Text(
                "Mission Information",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 18),

              _buildInfoCard(
                context,
                icon: Icons.schedule,
                title: "Deadline",
                value: mission.deadlineLabel,
                color: mission.isLate
                    ? AppColors.danger
                    : mission.isUrgent
                    ? Colors.orange
                    : AppColors.primary,
              ),

              const SizedBox(height: 14),

              _buildInfoCard(
                context,
                icon: Icons.timer,
                title: "Cooldown",
                value: mission.canComplete
                    ? "Mission bisa diselesaikan"
                    : "${mission.cooldownRemainingHours} jam lagi",
                color: mission.canComplete ? AppColors.success : Colors.orange,
              ),

              const SizedBox(height: 14),

              _buildInfoCard(
                context,
                icon: Icons.workspace_premium,
                title: "Reward XP",
                value: mission.xp,
                color: AppColors.success,
              ),

              const SizedBox(height: 30),

              // ── Status Section ─────────────────────
              Text(
                "Status",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Icon(
                      mission.isCompleted
                          ? Icons.check_circle
                          : Icons.pending_actions,
                      color: mission.isCompleted
                          ? AppColors.success
                          : Colors.orange,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      mission.isCompleted
                          ? "Mission Completed"
                          : "Mission In Progress",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: mission.isCompleted
                            ? AppColors.success
                            : Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      mission.isCompleted
                          ? "Kerja bagus! XP sudah diberikan."
                          : "Selesaikan mission untuk mendapatkan reward XP.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary(context)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // ── Complete Button ────────────────────
              if (!mission.isCompleted)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton.icon(
                    onPressed: mission.canComplete
                        ? () {
                            missionController.completeMission(
                              mission.id,
                              mission.xpValue,
                            );
                            Get.snackbar(
                              "🎉 Mission Completed",
                              "${mission.xp} berhasil didapatkan!",
                              backgroundColor: AppColors.success,
                              colorText: Colors.black,
                              snackPosition: SnackPosition.TOP,
                            );
                            Get.back();
                          }
                        : null,
                    icon: const Icon(Icons.check_circle),
                    label: const Text(
                      "Complete Mission",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white54,
                      disabledBackgroundColor: Colors.grey.shade800,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ── Info Card ───────────────────────────────────────
  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Category Color ─────────────────────────────────
  Color _getCategoryColor(MissionCategory category) {
    switch (category) {
      case MissionCategory.quiz:
        return Colors.blue;
      case MissionCategory.laporan:
        return Colors.orange;
      case MissionCategory.presentasi:
        return Colors.purple;
      case MissionCategory.uts:
        return Colors.red;
      case MissionCategory.uas:
        return Colors.green;
      case MissionCategory.lainnya:
        return AppColors.primary;
    }
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/mission_model.dart';
import '../add_edit_mission/add_edit_mission_page.dart';
import '../../shared/dialogs/xp_reward_dialog.dart';
import 'mission_list_controller.dart';
import '../mission_detail/mission_detail_page.dart';

class MissionListPage extends StatelessWidget {
  const MissionListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MissionListController());

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Tugas Saya'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditMissionPage()),
        ),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (controller.missions.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_outlined,
                  size: 72,
                  color: AppColors.textSecondary(context).withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'Belum ada tugas',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary(context).withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap + untuk tambah tugas baru',
                  style: TextStyle(
                    color: AppColors.textSecondary(context).withOpacity(0.4),
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          itemCount: controller.missions.length,
          itemBuilder: (context, index) {
            final mission = controller.missions[index];
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Get.to(() => MissionDetailPage(mission: mission));
              },
              child: _MissionCard(
                mission: mission,
                onComplete: () async {
                  final xpEarned = mission.xpValue;

                  await controller.completeMission(mission.id, xpEarned);

                  if (!context.mounted) return;

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (dialogContext) {
                      return XpRewardDialog(
                        xpEarned: xpEarned,
                        matkul: mission.matkul,
                        category:
                            '${mission.category.icon} ${mission.category.label}',
                        currentXp: controller.profileController.xp.value,
                        xpToNextLevel:
                            controller.profileController.xpToNextLevel,
                        level: controller.profileController.level.value,
                      );
                    },
                  );
                },
                onDelete: () => controller.deleteMission(mission.id),
              ),
            );
          },
        );
      }),
    );
  }
}

class _MissionCard extends StatelessWidget {
  final MissionModel mission;
  final VoidCallback onComplete;
  final VoidCallback onDelete;

  const _MissionCard({
    required this.mission,
    required this.onComplete,
    required this.onDelete,
  });

  bool get _canComplete => mission.canComplete;

  @override
  Widget build(BuildContext context) {
    final canComplete = _canComplete;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: mission.isLate
              ? AppColors.danger.withOpacity(0.4)
              : mission.isUrgent
              ? AppColors.warning.withOpacity(0.3)
              : AppColors.border(context),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${mission.category.icon} ${mission.category.label}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                mission.xp,
                style: TextStyle(
                  color: mission.isLate ? AppColors.danger : AppColors.success,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            mission.title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor(context),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            mission.matkul,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 14,
                color: mission.isLate
                    ? AppColors.danger
                    : mission.isUrgent
                    ? AppColors.warning
                    : AppColors.textSecondary(context),
              ),
              const SizedBox(width: 4),
              Text(
                mission.deadlineLabel,
                style: TextStyle(
                  color: mission.isLate
                      ? AppColors.danger
                      : mission.isUrgent
                      ? AppColors.warning
                      : AppColors.textSecondary(context),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onDelete,
                child: Icon(
                  Icons.delete_outline,
                  color: AppColors.textSecondary(context).withOpacity(0.4),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Tooltip(
                message: canComplete
                    ? ''
                    : 'Tunggu ${mission.cooldownRemainingLabel}',
                child: GestureDetector(
                  onTap: canComplete ? onComplete : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: canComplete
                          ? AppColors.primary
                          : AppColors.border(context),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      canComplete ? 'Selesai ✓' : '🔒 Belum',
                      style: TextStyle(
                        color: canComplete
                            ? Colors.white
                            : AppColors.textSecondary(context),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (!canComplete) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.border(context),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lock_clock_outlined,
                    size: 12,
                    color: AppColors.textSecondary(context).withOpacity(0.5),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Bisa diselesaikan dalam ${mission.cooldownRemainingLabel}',
                    style: TextStyle(
                      color: AppColors.textSecondary(context).withOpacity(0.6),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
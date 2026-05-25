import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';
import '../../controllers/auth_controller.dart';
import 'profile_controller.dart';
import 'package:flutter/services.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────
              Text(
                "Profile",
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
                      border: Border.all(
                        color: AppColors.border(context),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Avatar
                        GestureDetector(
                          onTap: () => _showAvatarPicker(context, controller),
                          child: Obx(
                            () => Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Container(
                                  width: 120,
                                  height: 120,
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
                                      color: AppColors.primary.withValues(alpha: 0.3),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withValues(alpha: 0.3),
                                        blurRadius: 15,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: SizedBox.expand(
                                    child: ClipOval(
                                      child: Image.asset(
                                        controller.selectedAvatar.value,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withValues(alpha: 0.4),
                                        blurRadius: 8,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Nama
                        Obx(
                          () => GestureDetector(
                            onTap: () => _showEditProfileSheet(context, controller),
                            child: Column(
                              children: [
                                Text(
                                  controller.displayName.value.isEmpty
                                      ? 'Student'
                                      : controller.displayName.value,
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textColor(context),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Tap untuk ubah nama',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary(context).withValues(alpha: 0.6),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Level title
                        Obx(
                          () => Text(
                            controller.levelTitle,
                            style: TextStyle(color: AppColors.textSecondary(context)),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // XP Progress bar
                        Obx(
                          () => Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'XP: ${controller.xp.value} / ${controller.xpToNextLevel}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary(context),
                                    ),
                                  ),
                                  Text(
                                    '${(controller.progress * 100).toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: controller.progress,
                                  minHeight: 8,
                                  backgroundColor: AppColors.border(context),
                                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Stats
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Obx(() => _buildStat(
                              context,
                              "Level",
                              "${controller.level.value}",
                              onTap: () => _showLevelInfoDialog(controller),
                            )),
                            Obx(() => _buildStat(
                              context,
                              "XP",
                              "${controller.xp.value}",
                              onTap: () => _showXpInfoDialog(controller),
                            )),
                            Obx(() => _buildStat(
                              context,
                              "Selesai",
                              "${controller.totalCompleted.value}",
                              onTap: () => Get.snackbar(
                                '📋 Total Mission',
                                '${controller.totalCompleted.value} mission berhasil diselesaikan!',
                                backgroundColor: AppColors.card(context),
                                colorText: AppColors.textColor(context),
                                snackPosition: SnackPosition.TOP,
                              ),
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ── Achievements ────────────────────────
              Text(
                "Achievements",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),

              const SizedBox(height: 16),

              Obx(
                () => GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                  children: [
                    _buildAchievement(
                      context,
                      icon: Icons.rocket_launch,
                      title: "First Mission",
                      unlocked: controller.totalCompleted.value >= 1,
                      desc: "Selesaikan mission pertama",
                      requirement: "1 mission",
                    ),
                    _buildAchievement(
                      context,
                      icon: Icons.local_fire_department,
                      title: "7 Days Streak",
                      unlocked: controller.level.value >= 3,
                      desc: "Capai level 3",
                      requirement: "Level 3",
                    ),
                    _buildAchievement(
                      context,
                      icon: Icons.task_alt,
                      title: "50 Missions",
                      unlocked: controller.totalCompleted.value >= 50,
                      desc: "Selesaikan 50 mission",
                      requirement: "50 mission",
                    ),
                    _buildAchievement(
                      context,
                      icon: Icons.workspace_premium,
                      title: "Elite Student",
                      unlocked: controller.level.value >= 8,
                      desc: "Capai level Elite",
                      requirement: "Level 8",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Logout
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "Logout",
                      middleText: "Yakin mau logout?",
                      textConfirm: "Logout",
                      textCancel: "Batal",
                      confirmTextColor: Colors.white,
                      buttonColor: AppColors.danger,
                      onConfirm: () {
                        Get.back();
                        authController.logout();
                      },
                    );
                  },
                  icon: const Icon(Icons.logout, color: AppColors.danger),
                  label: const Text(
                    "Logout",
                    style: TextStyle(
                      color: AppColors.danger,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.danger),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ── Stat Tile ───────────────────────────────────────
  Widget _buildStat(BuildContext context, String title, String value, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor(context),
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: TextStyle(color: AppColors.textSecondary(context))),
          const SizedBox(height: 2),
          Container(
            height: 1.5,
            width: 30,
            color: AppColors.primary.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }

  // ── Achievement Card ────────────────────────────────
  Widget _buildAchievement(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool unlocked,
    required String desc,
    required String requirement,
  }) {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          unlocked ? '🏆 $title' : '🔒 Terkunci',
          unlocked ? desc : 'Butuh $requirement untuk membuka ini',
          backgroundColor: unlocked ? AppColors.primary : AppColors.card(context),
          colorText: unlocked ? Colors.white : AppColors.textColor(context),
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: unlocked
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.border(context),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              unlocked ? icon : Icons.lock_outline,
              color: unlocked ? AppColors.primary : AppColors.textSecondary(context),
              size: 42,
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: unlocked ? AppColors.textColor(context) : AppColors.textSecondary(context),
              ),
            ),
            if (!unlocked) ...[
              const SizedBox(height: 4),
              Text(
                requirement,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary(context)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ── Level Dialog ────────────────────────────────────
  void _showLevelInfoDialog(ProfileController controller) {
    Get.dialog(
      Builder(
        builder: (context) => Dialog(
          backgroundColor: AppColors.card(context),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '⚔️ Level Info',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor(context),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                  () => Text(
                    'Level ${controller.level.value}',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Text(
                    controller.levelTitle,
                    style: TextStyle(color: AppColors.textSecondary(context)),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                  () => Text(
                    'Butuh ${controller.xpToNextLevel - controller.xp.value} XP lagi untuk naik level',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: AppColors.textSecondary(context)),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── XP Dialog ───────────────────────────────────────
  void _showXpInfoDialog(ProfileController controller) {
    Get.dialog(
      Builder(
        builder: (context) => Dialog(
          backgroundColor: AppColors.card(context),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '✨ XP Info',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor(context),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                  () => Text(
                    '${controller.xp.value} XP',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Column(
                    children: [
                      Text(
                        'Target: ${controller.xpToNextLevel} XP',
                        style: TextStyle(color: AppColors.textSecondary(context), fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: controller.progress,
                          minHeight: 10,
                          backgroundColor: AppColors.border(context),
                          valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${(controller.progress * 100).toInt()}% menuju level berikutnya',
                        style: TextStyle(color: AppColors.textSecondary(context), fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Avatar Picker ───────────────────────────────────
  void _showAvatarPicker(BuildContext context, ProfileController controller) {
    final avatars = [
      'assets/avatars/avatar1.jpg',
      'assets/avatars/avatar2.jpg',
      'assets/avatars/avatar3.jpg',
      'assets/avatars/avatar4.jpg',
      'assets/avatars/avatar5.jpg',
      'assets/avatars/avatar6.jpg',
    ];

    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Pilih Avatar',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor(context),
                  ),
                ),
                const SizedBox(height: 24),
                GridView.builder(
                  shrinkWrap: true,
                  itemCount: avatars.length,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final avatar = avatars[index];
                    return GestureDetector(
                      onTap: () async {
                        await controller.updateAvatar(avatar);
                        Get.back();
                      },
                      child: Obx(
                        () => Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: controller.selectedAvatar.value == avatar
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: SizedBox.expand(
                              child: Image.asset(avatar, fit: BoxFit.cover),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Edit Profile Sheet ──────────────────────────────
  void _showEditProfileSheet(BuildContext context, ProfileController controller) {
    final nameCtrl = TextEditingController(text: controller.displayName.value);

    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        padding: EdgeInsets.only(
          top: 24,
          left: 24,
          right: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textColor(context),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Nama',
                style: TextStyle(color: AppColors.textSecondary(context), fontSize: 13),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: nameCtrl,
                inputFormatters: [LengthLimitingTextInputFormatter(15)],
                style: TextStyle(color: AppColors.textColor(context)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.background(context),
                  hintText: 'Nama kamu',
                  hintStyle: TextStyle(color: AppColors.hint(context)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () async {
                    final newName = nameCtrl.text.trim();
                    if (newName.isEmpty) return;
                    await controller.updateDisplayName(newName);
                    Get.back();
                    Get.snackbar(
                      '✅ Berhasil',
                      'Nama diperbarui!',
                      backgroundColor: AppColors.success,
                      colorText: Colors.black,
                      snackPosition: SnackPosition.TOP,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Simpan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
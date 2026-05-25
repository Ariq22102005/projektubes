import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../app/theme/app_colors.dart';

class XpRewardDialog extends StatelessWidget {
  final int xpEarned;
  final String matkul;
  final String category;
  final int currentXp;
  final int xpToNextLevel;
  final int level;

  const XpRewardDialog({
    super.key,
    required this.xpEarned,
    required this.matkul,
    required this.category,
    required this.currentXp,
    required this.xpToNextLevel,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (currentXp / xpToNextLevel).clamp(0.0, 1.0);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Lottie animation
            SizedBox(
              width: 90,
              height: 90,
              child: Lottie.asset(
                'assets/animations/mission_complete.json',
                repeat: false,
              ),
            ),

            const SizedBox(height: 10),

            // Judul
            const Text(
              'Tugas Selesai!',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 4),

            // Nama matkul
            Text(
              matkul,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.35),
              ),
            ),

            const SizedBox(height: 12),

            // XP badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.success.withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '+$xpEarned',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'XP',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.success.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Tags kategori + bonus
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTag(category),
                const SizedBox(width: 6),
                if (xpEarned > 100)
                  _buildTag('+25 bonus'),
              ],
            ),

            const SizedBox(height: 14),

            // XP progress bar
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$currentXp / $xpToNextLevel XP',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withOpacity(0.25),
                      ),
                    ),
                    Text(
                      'Lv $level',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withOpacity(0.25),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor:
                        Colors.white.withOpacity(0.07),
                    valueColor: const AlwaysStoppedAnimation(
                      AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Tombol
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Lanjutkan',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
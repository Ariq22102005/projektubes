import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';

class MissionCard extends StatelessWidget {

  final String title;
  final String deadline;
  final String xp;

  final VoidCallback onComplete;

  const MissionCard({
    super.key,
    required this.title,
    required this.deadline,
    required this.xp,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Expanded(

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  deadline,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  xp,
                  style: const TextStyle(
                    color: AppColors.success,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          IconButton(

            onPressed: onComplete,

            icon: const Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 34,
            ),
          ),
        ],
      ),
    );
  }
}
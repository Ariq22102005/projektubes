import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';

class XpProgressBar extends StatelessWidget {

  final double value;

  const XpProgressBar({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    return ClipRRect(

      borderRadius: BorderRadius.circular(30),

      child: LinearProgressIndicator(

        value: value,

        minHeight: 14,

        backgroundColor: Colors.white10,

        valueColor:
            const AlwaysStoppedAnimation(
          AppColors.primary,
        ),
      ),
    );
  }
}
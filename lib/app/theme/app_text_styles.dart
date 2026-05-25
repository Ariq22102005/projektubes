// lib/app/theme/app_text_styles.dart

import 'package:flutter/material.dart';

class AppTextStyles {
  // Headings
  static const h1 = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    letterSpacing: -1.0,
    height: 1.1,
  );

  static const h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const h3 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    height: 1.3,
  );

  static const h4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    height: 1.3,
  );

  // Body
  static const bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.white,
    height: 1.5,
  );

  static const bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.white,
    height: 1.5,
  );

  static const bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: Colors.white,
    height: 1.4,
  );

  // Label
  static const labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.1,
  );

  static const labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.2,
  );

  static const labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: Colors.white,
    letterSpacing: 0.3,
  );

  // Muted (abu-abu)
  static const muted = TextStyle(fontSize: 14, color: Colors.grey, height: 1.5);

  static const mutedSmall = TextStyle(
    fontSize: 12,
    color: Colors.grey,
    height: 1.4,
  );

  // XP & game elements
  static const xpLarge = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.bold,
    color: Color(0xFF00E676),
    height: 1.0,
  );

  static const xpMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Color(0xFF00E676),
  );

  static const level = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: Color(0xFF7C4DFF),
    letterSpacing: 1.0,
  );

  // Button
  static const buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    letterSpacing: 0.3,
  );

  static const buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  // Caption
  static const caption = TextStyle(
    fontSize: 11,
    color: Colors.white38,
    letterSpacing: 0.2,
  );
}

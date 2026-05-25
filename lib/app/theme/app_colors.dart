import 'package:flutter/material.dart';

class AppColors {
  // ── BRAND COLORS ──────────────────────────────────────────
  static const Color primary = Color(0xFF7C4DFF);
  static const Color primaryDark = Color(0xFF6A3FE5);
  static const Color secondary = Color(0xFF00E5FF);
  static const Color accent = Color(0xFFFFB300);

  // ── STATUS COLORS ──────────────────────────────────────────
  static const Color success = Color(0xFF00E676);
  static const Color warning = Color(0xFFFFD600);
  static const Color danger = Color(0xFFFF5252);

  // ── LIGHT THEME COLORS (STATIC CONSTANTS) ──────────────────────────────────────────
  static const Color lightBackground = Color(0xFFF4F4F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF9F9FB);
  static const Color lightText = Color(0xFF1A1A2E);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightBorder = Color(0xFFE5E7EB);
  static const Color lightDivider = Color(0xFFEAEAEE);
  static const Color lightHint = Color(0xFF9CA3AF);

  // ── DARK THEME COLORS (STATIC CONSTANTS) ──────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0F111A);
  static const Color darkSurface = Color(0xFF1A1C25);
  static const Color darkCard = Color(0xFF252B37);
  static const Color darkText = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B9C9);
  static const Color darkBorder = Color(0xFF3A4555);
  static const Color darkDivider = Color(0xFF2A3045);
  static const Color darkHint = Color(0xFF8B95A8);

  // ── CATEGORY COLORS ──────────────────────────────────────────
  static const Color catMath = Color(0xFF3B82F6);
  static const Color catScience = Color(0xFF10B981);
  static const Color catLanguage = Color(0xFFF59E0B);
  static const Color catSocial = Color(0xFFF97316);
  static const Color catProgramming = Color(0xFF8B5CF6);
  static const Color catOther = Color(0xFF6B7280);

  // ── RANK COLORS ──────────────────────────────────────────
  static const Color rankFreshman = Color(0xFF94A3B8);
  static const Color rankScholar = Color(0xFF60A5FA);
  static const Color rankChallenger = Color(0xFF34D399);
  static const Color rankElite = Color(0xFFF59E0B);
  static const Color rankMaster = Color(0xFFA855F7);
  static const Color rankLegend = Color(0xFFEC4899);

  // ── DYNAMIC COLORS (Theme-aware) - UNTUK WIDGET YANG BISA MENERIMA FUNCTION ──────────────────────────────────────────
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightBackground
        : darkBackground;
  }

  static Color surface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightSurface
        : darkSurface;
  }

  static Color card(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightCard
        : darkCard;
  }

  static Color textColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightText
        : darkText;
  }

  static Color textSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightTextSecondary
        : darkTextSecondary;
  }

  static Color border(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightBorder
        : darkBorder;
  }

  static Color divider(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightDivider
        : darkDivider;
  }

  static Color hint(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightHint
        : darkHint;
  }
}
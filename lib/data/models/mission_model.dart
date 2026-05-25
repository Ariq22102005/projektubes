import '../../core/services/link_detector_service.dart';

enum MissionCategory { quiz, laporan, presentasi, uts, uas, lainnya }

extension MissionCategoryExtension on MissionCategory {
  String get label {
    switch (this) {
      case MissionCategory.quiz:        return 'Quiz';
      case MissionCategory.laporan:     return 'Laporan';
      case MissionCategory.presentasi:  return 'Presentasi';
      case MissionCategory.uts:         return 'UTS';
      case MissionCategory.uas:         return 'UAS';
      case MissionCategory.lainnya:     return 'Lainnya';
    }
  }

  int get baseXp {
    switch (this) {
      case MissionCategory.quiz:        return 50;
      case MissionCategory.laporan:     return 100;
      case MissionCategory.presentasi:  return 150;
      case MissionCategory.uts:         return 250;
      case MissionCategory.uas:         return 300;
      case MissionCategory.lainnya:     return 75;
    }
  }

  int get cooldownHours {
    switch (this) {
      case MissionCategory.quiz:        return 2;
      case MissionCategory.laporan:     return 8;
      case MissionCategory.presentasi:  return 8;
      case MissionCategory.uts:         return 12;
      case MissionCategory.uas:         return 12;
      case MissionCategory.lainnya:     return 2;
    }
  }

  String get icon {
    switch (this) {
      case MissionCategory.quiz:        return '📝';
      case MissionCategory.laporan:     return '📄';
      case MissionCategory.presentasi:  return '🎤';
      case MissionCategory.uts:         return '📚';
      case MissionCategory.uas:         return '🎓';
      case MissionCategory.lainnya:     return '📌';
    }
  }

  static MissionCategory fromString(String value) {
    return MissionCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => MissionCategory.lainnya,
    );
  }
}

class MissionModel {
  final String id;
  final String title;
  final String matkul;
  final MissionCategory category;
  final DateTime deadline;
  final bool isCompleted;
  final DateTime createdAt;
  final String? externalUrl;

  MissionModel({
    this.id = '',
    required this.title,
    required this.matkul,
    required this.category,
    required this.deadline,
    this.isCompleted = false,
    DateTime? createdAt,
    this.externalUrl,
  }) : createdAt = createdAt ?? DateTime.now();

  DateTime get availableAt =>
      createdAt.add(Duration(hours: category.cooldownHours));

  bool get canComplete {
    if (isCompleted) return false;
    return DateTime.now().isAfter(availableAt) ||
        DateTime.now().isAtSameMomentAs(availableAt);
  }

  int get cooldownRemainingMinutes {
    if (canComplete) return 0;
    final remaining = availableAt.difference(DateTime.now());
    return remaining.isNegative ? 0 : remaining.inMinutes + 1;
  }

  int get cooldownRemainingHours {
    if (canComplete) return 0;
    final remaining = availableAt.difference(DateTime.now());
    return remaining.isNegative ? 0 : remaining.inHours + 1;
  }

  String get cooldownRemainingLabel {
    if (canComplete) return '';
    final remaining = availableAt.difference(DateTime.now());
    if (remaining.isNegative) return '';
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes % 60;
    if (hours > 0 && minutes > 0) return '$hours jam $minutes menit lagi';
    if (hours > 0) return '$hours jam lagi';
    return '$minutes menit lagi';
  }

  int get xpValue {
    final base = category.baseXp;
    final now = DateTime.now();
    final diff = deadline.difference(now).inDays;
    if (isCompleted) return 0;
    if (diff < 0) return (base * 0.5).round();
    if (diff < 1) return base;
    if (diff > 3) return base + 25;
    return base;
  }

  String get xp => '+$xpValue XP';

  String get deadlineLabel {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final deadlineDay = DateTime(deadline.year, deadline.month, deadline.day);
    final diff = deadlineDay.difference(today).inDays;
    if (diff < 0) return 'Telat ${diff.abs()} hari';
    if (diff == 0) return 'Hari ini!';
    if (diff == 1) return 'Besok';
    return '$diff hari lagi';
  }

  bool get isUrgent {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final deadlineDay = DateTime(deadline.year, deadline.month, deadline.day);
    final diff = deadlineDay.difference(today).inDays;
    return diff <= 1 && diff >= 0;
  }

  bool get isLate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final deadlineDay = DateTime(deadline.year, deadline.month, deadline.day);
    return today.isAfter(deadlineDay);
  }

  ExternalPlatform? get platform => externalUrl != null
      ? LinkDetectorService.detect(externalUrl!)
      : null;

  bool get hasExternalLink => externalUrl != null && externalUrl!.isNotEmpty;

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'matkul': matkul,
      'category': category.name,
      'deadline': deadline.toIso8601String(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      if (externalUrl != null) 'externalUrl': externalUrl,
    };
  }

  factory MissionModel.fromMap(String id, Map<String, dynamic> map) {
    return MissionModel(
      id: id,
      title: map['title'] ?? '',
      matkul: map['matkul'] ?? '',
      category: MissionCategoryExtension.fromString(map['category'] ?? 'lainnya'),
      deadline: DateTime.parse(map['deadline'] ?? DateTime.now().toIso8601String()),
      isCompleted: map['isCompleted'] ?? false,
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      externalUrl: map['externalUrl'],
    );
  }
}
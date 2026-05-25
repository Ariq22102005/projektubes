import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive variables
  var displayName = ''.obs;
  var selectedAvatar = 'assets/avatars/avatar1.png'.obs;
  var level = 1.obs;
  var xp = 0.obs;
  var totalCompleted = 0.obs;

  late User? currentUser;

  @override
  void onInit() {
    super.onInit();
    currentUser = _auth.currentUser;
    fetchUserData();
  }

  // Fetch User Data
  Future<void> fetchUserData() async {
    try {
      if (currentUser == null) return;

      final doc = await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        displayName.value = data['displayName'] ?? '';
        selectedAvatar.value = data['avatar'] ?? 'assets/avatars/avatar1.png';
        level.value = data['level'] ?? 1;
        xp.value = data['xp'] ?? 0;
        totalCompleted.value = data['totalCompleted'] ?? 0;
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  // Update Display Name
  Future<void> updateDisplayName(String newName) async {
    try {
      if (currentUser == null) return;
      displayName.value = newName;

      // Gunakan set merge untuk keamanan data
      await _firestore.collection('users').doc(currentUser!.uid).set({
        'displayName': newName,
      }, SetOptions(merge: true));

      await currentUser!.updateDisplayName(newName);
    } catch (e) {
      Get.snackbar('❌ Error', 'Gagal update nama: $e');
    }
  }

  // Update Avatar
  Future<void> updateAvatar(String avatarPath) async {
    try {
      if (currentUser == null) return;
      selectedAvatar.value = avatarPath;

      await _firestore.collection('users').doc(currentUser!.uid).set({
        'avatar': avatarPath,
      }, SetOptions(merge: true));

      Get.snackbar('✅ Avatar Updated', 'Avatar berhasil diganti');
    } catch (e) {
      Get.snackbar('❌ Error', 'Gagal update avatar');
    }
  }

  // ADD XP (FULL FIX)
  Future<void> addXp(int xpAmount) async {
    try {
      if (currentUser == null) return;

      final newXp = xp.value + xpAmount;
      // Logika level: naik setiap 500 XP
      final newLevel = (newXp ~/ 500) + 1; 
      final newTotalCompleted = totalCompleted.value + 1;

      // Update state lokal
      xp.value = newXp;
      totalCompleted.value = newTotalCompleted;
      level.value = newLevel;

      await _firestore.collection('users').doc(currentUser!.uid).set({
        'xp': newXp,
        'level': newLevel,
        'totalCompleted': newTotalCompleted,
      }, SetOptions(merge: true));

      print('✅ XP updated: +$xpAmount. Total XP: $newXp');
    } catch (e) {
      print('Error adding XP: $e');
      Get.snackbar('❌ Error', 'Gagal menambah XP ke database');
    }
  }

  // Level Title
  String get levelTitle {
    final lvl = level.value;
    if (lvl < 3) return 'Beginner';
    if (lvl < 5) return 'Intermediate';
    if (lvl < 8) return 'Advanced';
    return '👑 Elite';
  }

  int get xpToNextLevel => level.value * 500;

  double get progress {
    return xp.value / xpToNextLevel;
  }
}
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../data/models/mission_model.dart';
import '../../profile/profile_controller.dart';

class MissionListController extends GetxController {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  var missions = <MissionModel>[].obs;
  var isLoading = true.obs;

  final profileController = Get.put(ProfileController());

  // Getter untuk UID yang lebih aman
  String get _uid {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User tidak sedang login!");
    return user.uid;
  }

  CollectionReference get _missionsRef =>
      _firestore.collection('users').doc(_uid).collection('missions');

  @override
  void onInit() {
    super.onInit();
    _listenToMissions();
  }

  void _listenToMissions() {
    _missionsRef
        .where('isCompleted', isEqualTo: false)
        .orderBy('deadline', descending: false)
        .snapshots()
        .listen(
          (snapshot) {
            missions.value = snapshot.docs
                .map(
                  (doc) => MissionModel.fromMap(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                  ),
                )
                .toList();
            isLoading.value = false;
          },
          onError: (error) {
            print("DEBUG: Error saat listen missions: $error");
          },
        );
  }

  Future<void> addMission(MissionModel mission) async {
    try {
      await _missionsRef.add(mission.toMap());
    } catch (e) {
      Get.snackbar('Error', 'Gagal menyimpan tugas: $e');
    }
  }

  Future<int> completeMission(String missionId, int xpEarned) async {
    try {
      // 1. Log untuk memastikan ID yang dikirim benar
      print("DEBUG: Mencoba menyelesaikan misi ID: $missionId");
      print("DEBUG: Path dokumen: ${_missionsRef.doc(missionId).path}");

      final docRef = _missionsRef.doc(missionId);
      final docSnapshot = await docRef.get();

      // 2. Cek apakah dokumen benar-benar ada
      if (!docSnapshot.exists) {
        print(
          "ERROR: Dokumen misi dengan ID $missionId tidak ditemukan di database!",
        );
        Get.snackbar('Error', 'Tugas tidak ditemukan. Coba refresh aplikasi.');
        return 0;
      }

      // 3. Update status
      await docRef.update({'isCompleted': true});

      // 4. Tambahkan XP
      await profileController.addXp(xpEarned);

      return xpEarned;
    } catch (e) {
      print("ERROR: Gagal menyelesaikan tugas: $e");
      Get.snackbar('Error', 'Gagal menyelesaikan tugas: $e');
      return 0;
    }
  }

  Future<void> deleteMission(String missionId) async {
    try {
      await _missionsRef.doc(missionId).delete();
    } catch (e) {
      Get.snackbar('Error', 'Gagal menghapus tugas: $e');
    }
  }

  List<MissionModel> get urgentMissions =>
      missions.where((m) => m.isUrgent || m.isLate).toList();
}

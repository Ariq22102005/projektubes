import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/link_detector_service.dart';

class ExternalLink {
  final String missionId;
  final String missionTitle;
  final String matkul;
  final String url;
  final ExternalPlatform platform;
  final DateTime createdAt;

  ExternalLink({
    required this.missionId,
    required this.missionTitle,
    required this.matkul,
    required this.url,
    required this.platform,
    required this.createdAt,
  });
}

class ExternalListController extends GetxController {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  var links = <ExternalLink>[].obs;
  var isLoading = true.obs;
  var searchQuery = ''.obs;

  final searchController = TextEditingController();

  String get _uid => _auth.currentUser!.uid;

  List<ExternalLink> get filteredLinks {
    if (searchQuery.value.isEmpty) return links;
    final q = searchQuery.value.toLowerCase();
    return links.where((l) =>
      l.missionTitle.toLowerCase().contains(q) ||
      l.matkul.toLowerCase().contains(q) ||
      LinkDetectorService.getName(l.platform).toLowerCase().contains(q),
    ).toList();
  }

  @override
  void onInit() {
    super.onInit();
    _loadLinks();
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });
  }

  void _loadLinks() {
    _firestore
        .collection('users')
        .doc(_uid)
        .collection('missions')
        .where('isCompleted', isEqualTo: false)
        .snapshots()
        .listen((snapshot) {
      final result = <ExternalLink>[];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final url = data['externalUrl'] as String?;
        if (url != null && url.isNotEmpty) {
          result.add(ExternalLink(
            missionId: doc.id,
            missionTitle: data['title'] ?? '',
            matkul: data['matkul'] ?? '',
            url: url,
            platform: LinkDetectorService.detect(url),
            createdAt: DateTime.parse(
              data['createdAt'] ?? DateTime.now().toIso8601String(),
            ),
          ));
        }
      }
      result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      links.value = result;
      isLoading.value = false;
    });
  }

  Future<void> openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      Get.snackbar('Error', 'Link tidak valid');
      return;
    }
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('Error', 'Tidak bisa membuka link ini');
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
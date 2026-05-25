import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Mission {

  final String title;
  bool isDone;

  Mission({
    required this.title,
    this.isDone = false,
  });
}

class MissionController extends GetxController {

  RxList<Mission> missions =
      <Mission>[].obs;

  final TextEditingController missionController =
      TextEditingController();

  void addMission() {

    if (missionController.text.isEmpty) {
      return;
    }

    missions.add(

      Mission(
        title: missionController.text,
      ),
    );

    missionController.clear();
  }

  void toggleMission(int index) {

    missions[index].isDone =
        !missions[index].isDone;

    missions.refresh();
  }
}
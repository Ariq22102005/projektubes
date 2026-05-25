import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/mission_controller.dart';

class HomePage extends StatelessWidget {

  HomePage({super.key});

  final AuthController authController =
      Get.find<AuthController>();

  final MissionController missionController =
      Get.put(MissionController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('AcademiX'),

        actions: [

          IconButton(

            onPressed: () {

              authController.logout();

            },

            icon: const Icon(Icons.logout),
          )
        ],
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller:
                  missionController
                      .missionController,

              decoration: InputDecoration(

                hintText: 'Tambah Mission',

                suffixIcon: IconButton(

                  onPressed: () {

                    missionController
                        .addMission();

                  },

                  icon: const Icon(Icons.add),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: Obx(() {

                return ListView.builder(

                  itemCount: missionController
                      .missions.length,

                  itemBuilder: (context, index) {

                    final mission =
                        missionController
                            .missions[index];

                    return Card(

                      child: ListTile(

                        title: Text(
                          mission.title,
                        ),

                        trailing: Icon(

                          mission.isDone
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                        ),
                      ),
                    );
                  },
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
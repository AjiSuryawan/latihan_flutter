import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_flutter/controllers/football_ctr.dart';
import 'package:latihan_flutter/routes/routes.dart';

class FootballPage extends GetView<FootballCtr> {
  const FootballPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Players"),
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
            itemCount: controller.players.length,
            itemBuilder: (context, index) {
              final player = controller.players[index];

              return InkWell(
                onTap: () {
                  print("player clicked ${player.name}");
                  Get.toNamed(Routes.footballdetail);
                },
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(player.image),
                  ),
                  title: Text(player.name),
                  subtitle: Text(
                    "position ${player.position} | team ${player.team}",
                  ),
                  trailing: const Icon(Icons.arrow_right),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

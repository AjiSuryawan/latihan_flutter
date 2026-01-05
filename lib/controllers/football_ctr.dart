import 'package:get/get.dart';
import 'package:latihan_flutter/models/football_model.dart';

class FootballCtr extends GetxController {
  var players = <FootballModel>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadFootballPlayer();
  }

  void loadFootballPlayer() {
    players.add(FootballModel(
        name: "Messi",
        position: "striker",
        team: "Barcelona",
        image: "https://randomuser.me/api/portraits/men/32.jpg"));
    players.add(FootballModel(
        name: "C. Ronaldo",
        position: "striker",
        team: "Real Madrid",
        image: "https://randomuser.me/api/portraits/men/32.jpg"));
  }
}

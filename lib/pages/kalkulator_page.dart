import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_flutter/components/mytextfield.dart';
import 'package:latihan_flutter/controllers/kalkulator_controller.dart';
import 'package:latihan_flutter/routes/routes.dart';

class KalkulatorPage extends StatelessWidget {
  const KalkulatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final KalkulatorController kalkulatorController = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Text("My Kalkulator"),
      ),
      body: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          children: [
            Mytextfield(
                label: "Angka 1",
                hint: "input angka 1",
                textEditingController: kalkulatorController.txtAngka1,
                isPassword: false,
                icon: Icons.numbers,
                fontSize: 14),
            Mytextfield(
                label: "Angka 2",
                hint: "input angka 2",
                textEditingController: kalkulatorController.txtAngka2,
                isPassword: false,
                icon: Icons.numbers,
                fontSize: 14),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                ElevatedButton(
                    onPressed: () {
                      kalkulatorController.penjumlahan();
                    },
                    child: Text("Penjumlahan")),
                ElevatedButton(onPressed: () {}, child: Text("Pengurangan")),
                ElevatedButton(onPressed: () {}, child: Text("Perkalian")),
                ElevatedButton(onPressed: () {}, child: Text("Pembagian")),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Obx(() => Text(
                  kalkulatorController.resultCalculator.value.toString(),
                  style: TextStyle(fontSize: 20),
                )),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
                onPressed: () {
                  Get.toNamed(Routes.football);
                },
                child: Text("go to main menu")),
          ],
        ),
      ),
    );
  }
}

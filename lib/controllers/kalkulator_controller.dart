import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KalkulatorController extends GetxController {
  var resultCalculator = 0.0.obs;
  final TextEditingController txtAngka1 = TextEditingController();
  final TextEditingController txtAngka2 = TextEditingController();

  void penjumlahan() {
    var jumlah = int.parse(txtAngka1.text) + int.parse(txtAngka2.text);
    print("hasil jumlah " + jumlah.toString());
    resultCalculator.value = jumlah as double;
  }
}

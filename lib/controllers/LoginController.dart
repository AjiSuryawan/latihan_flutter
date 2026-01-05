import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latihan_flutter/models/LoginResponse.dart';

class LoginController extends GetxController {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  final isLoading = false.obs;
  final LoginResponse? loginResult = null;
  final token = ''.obs;

  Future<void> login() async {
    isLoading.value = true;

    final url = Uri.parse('https://mediadwi.com/api/latihan/login');

    try {
      final response = await http.post(
        url,
        // headers: {
        //   'Content-Type': 'application/x-www-form-urlencoded',
        // },
        body: {
          'username': usernameC.text,
          'password': passwordC.text,
        },
      );

      final jsonBody = jsonDecode(response.body);

      if (response.statusCode == 200 && jsonBody['status'] == true) {
        final result = LoginResponse.fromJson(jsonBody);

        token.value = result.token;

        Get.snackbar('Success', result.message);
      } else {
        Get.snackbar('Error', jsonBody['message'] ?? 'Login failed');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameC.dispose();
    passwordC.dispose();
    super.onClose();
  }
}

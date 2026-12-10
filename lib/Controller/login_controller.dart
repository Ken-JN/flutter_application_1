import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/login_model.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  var isLoading = false.obs;
  var loginModel = Rxn<LoginModel>();

  void login() async {
    if (txtUsername.text.isEmpty || txtPassword.text.isEmpty) {
      Get.snackbar("Error", "Username dan Password harus diisi");
    } else {
      try {
        isLoading.value = true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");

        final response = await http.post(url, body: {
          "username": txtUsername.text.toString(),
          "password": txtPassword.text.toString(),
        });

        isLoading.value = false;

        if (response.statusCode == 200) {
          loginModel.value = loginModelFromJson(response.body);

          if (loginModel.value?.status == true) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('token', loginModel.value!.token);

            Get.snackbar("Success", loginModel.value!.message.toString());
            Get.offAllNamed(Routes.menudrawer);
          } else {
            Get.snackbar("Error", loginModel.value!.message.toString());
          }
        } else {
          Get.snackbar("Error", "Check internet connection");
        }
      } catch (e) {
        isLoading.value = false;
        Get.snackbar("Error", e.toString());
      }
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');

    txtUsername.clear();
    txtPassword.clear();
    loginModel.value = null;

    Get.snackbar("Logout", "Berhasil keluar dari akun");
    Get.offAllNamed(Routes.login);
  }
}

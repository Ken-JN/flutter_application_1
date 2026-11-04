import 'package:flutter/material.dart';
import 'package:flutter_application_1/Components/custom_textField.dart';
import 'package:flutter_application_1/Controller/login_controller.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ini Login Page king")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                "Welkam tu ma paradiseee",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(20),
              child: CustomTextField(
                textColor: Colors.black,
                txtController: controller.txtUsername,
                MyHint: "Username",
              ),
            ),
            Container(
              margin: const EdgeInsets.all(20),
              child: CustomTextField( 
                textColor: Colors.black,
                txtController: controller.txtPassword,
                MyHint: "Password",
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            controller.login();
                          },
                          child: const Text('Login'),
                        ),
                        const SizedBox(width: 15),
                        ElevatedButton(
                          onPressed: () {
                            Get.toNamed(Routes.registration);
                          },
                          child: const Text('Register'),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_application_1/Models/football_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class FootballController extends GetxController {
  var isLoading = false.obs;

  var footballModel = Rxn<FootballModel>();
  var listTeam = <Table>[].obs;

  @override
  void onInit() {
    super.onInit();
    getFootball();
  }

  // method hit API
  void getFootball() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/lookuptable.php?l=4328&s=2025-2026",
      );

      final response = await http.get(url);

      isLoading.value = false;
      if (response.statusCode == 200) {
        footballModel.value = footballModelFromJson(response.body);

        if (footballModel.value != null &&
            footballModel.value!.table.isNotEmpty) {
          listTeam.value = footballModel.value!.table;
        } else {
          Get.snackbar("Failed", "Data is empty");
        }
      } else {
        Get.snackbar("Failed", "Check internet connection");
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Failed", e.toString());
    }
  }
}

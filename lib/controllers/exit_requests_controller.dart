import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/exit_request_model.dart';
import '../services/api_service.dart';

class ExitRequestsController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<ExitRequest> exitRequests = <ExitRequest>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchExitRequests();
  }

  Future<void> fetchExitRequests() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final requests = await apiService.getExitRequests();
      exitRequests.value = requests;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addExitRequest(String dateSortie, String heureDebut, String heureFin, String libelle) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addExitRequest(
        libelle: libelle,
        dateSortie: dateSortie,
        heureDebut: heureDebut,
        heureFin: heureFin,
      );
      await fetchExitRequests();
      Get.back();
      Get.snackbar('Succès', 'Demande de sortie ajoutée', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}

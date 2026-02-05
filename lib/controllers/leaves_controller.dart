import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/leave_model.dart';
import '../services/api_service.dart';

class LeavesController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Leave> leaves = <Leave>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLeaves();
  }

  Future<void> fetchLeaves() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedLeaves = await apiService.getMyLeaves();
      leaves.value = fetchedLeaves;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addLeave(String dateDebut, String dateFin, String libelle, String ttjourneDebut, String ttjourneFin) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addLeave(
        dateDebut: dateDebut,
        dateFin: dateFin,
        libelle: libelle,
        ttjourneDebut: ttjourneDebut,
        ttjourneFin: ttjourneFin,
      );
      await fetchLeaves();
      Get.back();
      Get.snackbar('Succès', 'Congé ajouté avec succès', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/planning_model.dart';
import '../services/api_service.dart';

class PlanningController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Planning> plannings = <Planning>[].obs;
  final RxList<PlanningType> planningTypes = <PlanningType>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPlanningTypes();
    fetchPlannings();
  }

  Future<void> fetchPlanningTypes() async {
    try {
      final types = await apiService.getPlanningTypes();
      planningTypes.value = types;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    }
  }

  Future<void> fetchPlannings() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final plans = await apiService.getPlannings();
      plannings.value = plans;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addPlanning({
    required String idTypeVisite,
    required String client,
    required String objet,
    required String datePrevu,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addPlanning(
        idTypeVisite: idTypeVisite,
        client: client,
        objet: objet,
        datePrevu: datePrevu,
      );
      await fetchPlannings();
      Get.back();
      Get.snackbar('Succès', 'Planning ajouté', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> executePlanning(int id, String pv) async {
    try {
      await apiService.executePlanning(id, pv);
      await fetchPlannings();
      Get.back();
      Get.snackbar('Succès', 'Planning exécuté', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> cancelPlanning(int id, String pv) async {
    try {
      await apiService.cancelPlanning(id, pv);
      await fetchPlannings();
      Get.back();
      Get.snackbar('Succès', 'Planning annulé', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}

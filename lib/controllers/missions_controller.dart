import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/mission_model.dart';
import '../services/api_service.dart';

class MissionsController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Mission> missions = <Mission>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMissions();
  }

  Future<void> fetchMissions() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedMissions = await apiService.getMissions();
      missions.value = fetchedMissions;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addMission({
    required String accompagnateur,
    required String carburant,
    required String dateDepart,
    required String heureDepart,
    required String minDepart,
    required String dateRetour,
    required String heureRetour,
    required String minRetour,
    required String destination,
    required String etrange,
    required String marque,
    required String nbCheveaux,
    required String moyenTransport,
    required int nbJour,
    required String objet,
    required String matricule,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addMission(
        accompagnateur: accompagnateur,
        carburant: carburant,
        dateDepart: dateDepart,
        heureDepart: heureDepart,
        minDepart: minDepart,
        dateRetour: dateRetour,
        heureRetour: heureRetour,
        minRetour: minRetour,
        destination: destination,
        etrange: etrange,
        marque: marque,
        nbCheveaux: nbCheveaux,
        moyenTransport: moyenTransport,
        nbJour: nbJour,
        objet: objet,
        matricule: matricule,
      );
      await fetchMissions();
      Get.back();
      Get.snackbar('Succès', 'Mission ajoutée avec succès', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/complaint_model.dart';
import '../services/api_service.dart';

class ComplaintsController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Complaint> complaints = <Complaint>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchComplaints();
  }

  Future<void> fetchComplaints() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final complaints = await apiService.getComplaints();
      this.complaints.value = complaints;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addComplaint(String reclamation) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addComplaint(reclamation);
      await fetchComplaints();
      Get.back();
      Get.snackbar('Succès', 'Réclamation ajoutée', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}

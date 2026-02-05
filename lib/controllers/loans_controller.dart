import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/loan_model.dart';
import '../services/api_service.dart';

class LoansController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<LoanDetail> loans = <LoanDetail>[].obs;
  final RxList<Loan> loanRequests = <Loan>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLoans();
    fetchLoanRequests();
  }

  Future<void> fetchLoans() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedLoans = await apiService.getLoans();
      loans.value = fetchedLoans;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchLoanRequests() async {
    try {
      final requests = await apiService.getLoanRequests();
      loanRequests.value = requests;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    }
  }

  Future<List<LoanAmortization>> getLoanAmortization(String encryptedId) async {
    try {
      return await apiService.getLoanAmortization(encryptedId);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      return [];
    }
  }

  Future<void> addLoanRequest(String motifPret, String datePret, int montantPret) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await apiService.addLoanRequest(
        motifPret: motifPret,
        datePret: datePret,
        montantPret: montantPret,
      );
      await fetchLoanRequests();
      Get.back();
      Get.snackbar('Succès', 'Demande de prêt ajoutée', backgroundColor: const Color.fromARGB(255, 45, 106, 79), colorText: Colors.white);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar('Erreur', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:get/get.dart';
import '../models/payslip_model.dart';
import '../services/api_service.dart';

class PayrollController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Payslip> payslips = <Payslip>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPayslips();
  }

  Future<void> fetchPayslips() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedPayslips = await apiService.getPayslips();
      payslips.value = fetchedPayslips;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
}

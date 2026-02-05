import 'package:get/get.dart';
import '../models/personal_info_model.dart';
import '../services/api_service.dart';

class PersonalInfoController extends GetxController {
  final ApiService apiService = ApiService();
  
  final RxList<Dependent> dependents = <Dependent>[].obs;
  final RxList<Benefit> benefits = <Benefit>[].obs;
  final RxList<Sanction> sanctions = <Sanction>[].obs;
  final RxList<Formation> formations = <Formation>[].obs;
  final RxList<Diploma> diplomas = <Diploma>[].obs;
  final RxList<Experience> experiences = <Experience>[].obs;
  
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllData();
  }

  Future<void> fetchAllData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final dep = await apiService.getDependents();
      dependents.value = dep;
      
      final ben = await apiService.getBenefits();
      benefits.value = ben;
      
      final san = await apiService.getSanctions();
      sanctions.value = san;
      
      final form = await apiService.getFormations();
      formations.value = form;
      
      final dip = await apiService.getDiplomas();
      diplomas.value = dip;
      
      final exp = await apiService.getExperiences();
      experiences.value = exp;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
}

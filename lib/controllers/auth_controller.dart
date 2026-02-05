import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  final ApiService apiService = ApiService();
  
  final Rx<User?> user = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  
  bool get isAuthenticated => user.value != null;

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    try {
      final savedUser = await apiService.getSavedUser();
      if (savedUser != null) {
        user.value = savedUser;
      }
    } catch (e) {
      errorMessage.value = 'Error checking auth status';
    }
  }

  Future<void> login(String username, String password) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final loginUser = await apiService.login(username, password);
      user.value = loginUser;
      errorMessage.value = '';
      
      // Navigate to main navigation page
      Get.offAllNamed('/main');
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      user.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      await apiService.logout();
      user.value = null;
      errorMessage.value = '';
      Get.offAllNamed('/login');
    } catch (e) {
      errorMessage.value = 'Logout failed';
    } finally {
      isLoading.value = false;
    }
  }
}

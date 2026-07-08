import 'package:auth_access_refresh_token_app/core/services/api_service_impl.dart';
import 'package:auth_access_refresh_token_app/models/login/LoginReguest.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController{
  var apiService = ApiServiceImpl();
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var isLoading = false.obs;

  @override
  void onInit(){
    super.onInit();
  }

  Future<void> onLogin() async {
    String username = usernameController.value.text;
    String password = passwordController.value.text;
    if(username.isEmpty){
      Get.snackbar("Error", "Username is reguired");
      return;
    }
    isLoading.value = true;
    if(password.isEmpty){
      Get.snackbar("Error", "Password is required");
      return;
    }

    var loginResponse = await apiService.login(body: LoginReguest(
      phoneNumber: username,
      password: password
    ));
    if(loginResponse.accessToken != null){
      Get.snackbar("Success", "Login Successfully");
    }
    else{
      Get.snackbar("Error", "Login Un Successfully");
    }
    isLoading.value = false;
  }
}
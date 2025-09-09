


import 'package:food/data/api/api_client.dart';
import 'package:food/models/signup_model.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepo {
  final ApiClient apiClient;
  final  SharedPreferences sharedPreferences;
  AuthRepo({
    required this.apiClient,
    required this.sharedPreferences
  });
  Future <Response> registration(SignupModel signupModel) async {
   return await apiClient.postData(Appconstants.registrationUrl,signupModel.toJson());
  }
   Future <Response> login(String email,String password) async {
   return await apiClient.postData(Appconstants.loginUrl,{"email":email,"password":password});
  }
 Future<bool> saveUserToken(String token) async {
    apiClient.token = token;
    apiClient.updateHeader(token);
    return await sharedPreferences.setString(Appconstants.token, token);
  }
  Future<void> saveUserInformation(String email,String password) async {
    try{
      await sharedPreferences.setString(Appconstants.email,email);
      await sharedPreferences.setString(Appconstants.password,password);
      
    }catch(e){
      throw e.toString();
    }
  }
  Future<String> getUserToken() async {
    return await sharedPreferences.getString(Appconstants.token)??"None";
  }
  bool clearSharedData(){
    sharedPreferences.remove(Appconstants.token);
    sharedPreferences.remove(Appconstants.password);
    sharedPreferences.remove(Appconstants.email);
    apiClient.token ='';
    apiClient.updateHeader('');
    return true;
  }
}
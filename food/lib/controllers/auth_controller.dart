import 'package:food/data/respository/auth_repo.dart';
import 'package:food/models/response_model.dart';
import 'package:food/models/signup_model.dart';
import 'package:get/get.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;
  AuthController({
    required this.authRepo
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ResponseModel>registration(SignupModel signupModel) async {
    _isLoading = true;
    update();
    Response response = await authRepo.registration(signupModel);
    late ResponseModel responseModel;

    if(response.statusCode==200){
      authRepo.saveUserToken(response.body["token"]);
      responseModel = ResponseModel(true, response.body["token"]);
    }else{
      responseModel = ResponseModel(false, response.statusText!);
    }
    _isLoading = false;
    update();
    return responseModel;
  }
  Future<ResponseModel>login(String email,String passowrd) async {
    _isLoading = true;
    update();
    Response response = await authRepo.login(email,passowrd);
    late ResponseModel responseModel;

    if(response.statusCode==200){
      authRepo.saveUserToken(response.body["token"]);
      //print(" my token is "+response.body["token"]);
      responseModel = ResponseModel(true, response.body["token"]);
    }else{
      responseModel = ResponseModel(false, response.statusText!);
    }
    _isLoading = false;
    update();
    return responseModel;
  }
  void saveUserInformation(String email,String password) async {
   authRepo.saveUserInformation(email, password);
  }
  bool clearSharedData(){
    return authRepo.clearSharedData();
  }
}
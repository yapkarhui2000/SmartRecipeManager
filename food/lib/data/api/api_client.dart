

import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

class ApiClient extends GetConnect implements GetxService{
  late String token;
  final String appBaseUrl;
  // ignore: unused_field
  late Map<String, String> _mainHeaders;

  ApiClient({
    required this.appBaseUrl,
  }){ 
    baseUrl =appBaseUrl;
    timeout =const Duration(seconds: 30);
    token = Appconstants.token;
    _mainHeaders ={
      'Content-type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
  }
  void updateHeader(String token){
    _mainHeaders={
      'Content-type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
  }
Future<Response> getData(String uri,{Map<String,String>? headers}) async {
  try {
    Response response = await get(uri,headers: headers??_mainHeaders);

    if (response.statusCode == 200) {
      return response;
    } else {
      return Response(statusCode: response.statusCode, statusText: "Error: ${response.statusText}");
    }
  } catch (e) {
    return Response(statusCode: 500, statusText: "Exception: $e");
  }
}
  Future <Response> postData(String url,dynamic body) async {
    try{
     Response response =await post(url, body,headers: _mainHeaders);
     return response;
    }catch(e){
      print(e.toString());
      return Response(statusCode: 1,statusText: e.toString());
    }
  }

}
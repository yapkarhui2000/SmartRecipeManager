class SignupModel {
  String name;
  String email;
  String password;

  SignupModel({
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String,dynamic> toJson(){
    final Map<String,dynamic> data = new Map<String,dynamic>();
    data["f_name"]= this.name;
    data['email']= this.email;
    data['password']=this.password;
    return data;
  }
} 
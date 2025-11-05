import 'package:flutter/material.dart';
import 'package:login_registration_screen/Api_service/api_service.dart';

class ApiProvider extends ChangeNotifier{

  bool _isloading =false;

  bool get isloding => _isloading;


  getRegistrationData( BuildContext context , String username,String Email,String Password,String first_name, String last_name){

    _isloading =true;
    notifyListeners();
    try{
    ApiService().UserRegistration(username, Email, Password, first_name, last_name).then((value){
      print(value);
      _isloading =false;
      notifyListeners();     
    });
    }catch(e){
      print("Server Error : $e");
    }    
    

  }
}
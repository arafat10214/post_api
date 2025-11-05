import 'dart:convert';

import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;

class ApiService {

  dynamic apiResponse;

  Future<dynamic> UserRegistration(String username, String email,String Password,String first_name, String last_name) async{

    
    final response =await http.post(Uri.parse("https://api.zhndev.site/wp-json/base/api/auth/register"),
    headers: {
      'Content-Type' : "application/json"
    },
    body: json.encode(
    {
      "username" : username,
      "email" : email,
      "password" : Password,
      "first_name" : first_name,
      "last_name" : last_name,
    }
    )
    );
    if(response.statusCode==201 || response.statusCode ==200){
      print(response.body);
      apiResponse =jsonDecode(response.body);
      
    }else{
      print("Loding faild : ${response.statusCode}");
    }
  }

}
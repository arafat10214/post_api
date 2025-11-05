import 'package:flutter/material.dart';
import 'package:login_registration_screen/Api_service/api_service.dart';
import 'package:login_registration_screen/provider/Api_provider.dart';
import 'package:login_registration_screen/prsentation/Login_screen.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegistrationScreen> {
  final TextEditingController username =TextEditingController();
  final TextEditingController email =TextEditingController();
  final TextEditingController password =TextEditingController();
  final TextEditingController first_name =TextEditingController();
  final TextEditingController last_name =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text("Registration Screen",style: TextStyle(
          color: Colors.blue,fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        ),
      ),
      body: Padding(padding: 
      EdgeInsetsGeometry.all(20),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: username,
              decoration: InputDecoration(
                labelText: "username",
                hintText: "Enter your UserName",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),

            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Enter your Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
             SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: password,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter your password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
             SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: first_name,
              decoration: InputDecoration(
                labelText: "first_name",
                hintText: "Enter your first_name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
             SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: last_name,
              decoration: InputDecoration(
                labelText: "last_name",
                hintText: "Enter your last_name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
            SizedBox(
              height: 40,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                fixedSize: Size(double.infinity, 20),
                
              ),
              onPressed: (){
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  Provider.of<ApiProvider>(context ,listen:  false).getRegistrationData(context, 
                  username.text.toString(),
                  email.text.toString(),
                  password.text.toString(),
                  first_name.text.toString(),
                  last_name.text.toString(),
                  );
                },);
                Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
              }
            , child: Provider.of<ApiProvider>(context).isloding ?
            CircularProgressIndicator():
            Text("Registration",style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),),
            ),
          ],
        ),
      ),
      ),

    );
  }
}
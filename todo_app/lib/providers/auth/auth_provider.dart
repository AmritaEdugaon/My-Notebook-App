import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user_model.dart';
import '../../views/task_screen/home_screen.dart';
import '../../views/auth/login_screen.dart';

class AuthProvider with ChangeNotifier{
  UserModel? user;
  bool isLogin=false;
  late SharedPreferences pref;
  bool isPasswordShow=false;

  AuthProvider (){
    loadData();
  }

  var firstNameController=TextEditingController();
  var lastNameController=TextEditingController();
  var emailController=TextEditingController();
  var passwordController=TextEditingController();
  final formKey=GlobalKey<FormState>();

  @override

  void dispose(){
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    passwordController.clear();
    super.dispose();
  }

  /// check status
  whereToGo(BuildContext context) async {

    pref=await SharedPreferences.getInstance();
    var logInKey=pref.getBool("logIn") ?? false;
    if(logInKey==true){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>HomeScreen(),));
    }
    else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>LoginScreen(),));
    }
  }

/// logout

  logOut(BuildContext context)async{
    pref=await SharedPreferences.getInstance();
    // await pref.clear();
    // user=null;
    isLogin=false;
    notifyListeners();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>LoginScreen(),));
  }
  //save data
  saveData(UserModel newUser)async{
    pref=await SharedPreferences.getInstance();
    await pref.setString("Firstname", newUser.firstName);
    await pref.setString("Lastname", newUser.lastName);
    await pref.setString("email", newUser.email);
    await pref.setString("password", newUser.password);
    await pref.setBool("logIn", true);
    user=newUser;
    isLogin=true;
    notifyListeners();
  }
  //showdata
  loadData()async{
    pref=await SharedPreferences.getInstance();
      String? firstName=pref.getString("Firstname");
      String? lastName=pref.getString("Lastname");
      String? email=pref.getString("email");
      String? password=pref.getString("password");

      if(firstName!=null&&lastName!=null&&email!=null&&password!=null){
        user=UserModel(firstName: firstName, lastName: lastName, email: email, password: password);
        isLogin=true;
        notifyListeners();
      }
  }

  //for exiting user
  Future<bool> matchData(String email,String password)async{
    pref=await SharedPreferences.getInstance();
    String? savedEmail=pref.getString("email");
    String? savedPassword=pref.getString("password");

    if(savedEmail==email && savedPassword==password){
      return true;
    }
    else{
      return false;
    }
  }

  //hide & show pass
 hideShow(){
    isPasswordShow = !isPasswordShow;
    notifyListeners();
 }
  setControllersFromUser() {
    if (user != null) {
      firstNameController.text = user!.firstName;
      lastNameController.text = user!.lastName;
      emailController.text = user!.email;
    }
  }

}
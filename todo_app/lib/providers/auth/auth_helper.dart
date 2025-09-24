import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthHelper{

  // Login => login key = true
  // logout => login key = false

  final bool _isLogin=false;

  bool get isLogIn=> _isLogin;

  BuildContext context;
  AuthHelper(this.context);

   logOut()async{
    final pref=await SharedPreferences.getInstance();
      pref.setBool("isLogIng", false);
    }

}
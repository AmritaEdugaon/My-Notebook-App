import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/models/user_model.dart';
import 'package:todo_app/providers/auth/auth_provider.dart';
import 'package:todo_app/views/auth/sign_in_screen.dart';

import '../task_screen/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  @override
  Widget build(BuildContext context) {
 var provider=Provider.of<AuthProvider>(context);
    return SafeArea(child: Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            gradient: RadialGradient(
                colors: [Color(0xFFC9E3EA),Color(0xFFA3A9AA),Color(0xff42c2e2)],
                center: Alignment(0,-0.6),
              radius: 1.2,
              stops: [0.0,0.5,1.2],
            )
        ),
        child: SingleChildScrollView(
          child: Form(
            key: provider.formKey,
            child: Padding(
              padding: const EdgeInsets.only(left: 10,right: 10),
              child: Column(
                spacing: 20,
                children: [
                  SizedBox(height: 50,),
                  Image.asset("assets/image/img.png",height: 60,width: 60,),
                  Text("Hi...!",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w600),),
                  Text("SignUp to join",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w400),),
                  TextFormField(
                    controller: provider.firstNameController,
                    decoration: InputDecoration(
                        labelText: "Enter Your FirstName",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        suffixIcon: Icon(Icons.person),
                        fillColor: Colors.white,
                        filled: true
                    ),
                    validator: (value) {
                      if(value==null||value.isEmpty){
                        return "Please Enter Your FirstName";
                      }
                      return null;}
                  ),
                  TextFormField(
                    controller: provider.lastNameController,
                    decoration: InputDecoration(
                        labelText: "Enter Your LastName",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        suffixIcon: Icon(Icons.person),
                        fillColor: Colors.white,
                        filled: true
                    ),
                    validator: (value) {
                      if(value==null||value.isEmpty) {
                        return "Please Enter Your LastName";
                      }
                      return null;}
                  ),
                  TextFormField(
                    controller: provider.emailController,
                    decoration: InputDecoration(
                        labelText: "Enter Your Email",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        suffixIcon: Icon(Icons.email),
                        fillColor: Colors.white,
                        filled: true
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an email address';
                      }
                      if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$').hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  Consumer<AuthProvider>(
                    builder: (BuildContext context, value, Widget? child) {
                      return TextFormField(
                        controller: provider.passwordController,
                        obscureText: provider.isPasswordShow,
                        decoration: InputDecoration(
                            labelText: "Enter Your Password",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            fillColor: Colors.white,
                            filled: true,
                            suffixIcon: IconButton(onPressed: () {
                              provider.hideShow();
                            }, icon: Icon(provider.isPasswordShow?Icons.visibility_off:Icons.visibility))
                        ),

                        validator: (value) {
                          if(value==null||value.isEmpty){
                            return "Please Enter Your password";
                          }
                          if( !RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(value)){
                            return "Please Enter Valid Password";
                          }
                          return null;
                        },
                      );
                    },
                  ),

                  SizedBox(
                    width: 250,
                    height: 50,
                    child: ElevatedButton(
                        style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.white)),
                        onPressed: () async {
                          if(provider.formKey.currentState!.validate()){
                            UserModel newUser=UserModel(
                                firstName: provider.firstNameController.text.trim(),
                                lastName: provider.lastNameController.text.trim(),
                                email: provider.emailController.text.trim(),
                                password: provider.passwordController.text.trim(),
                            );
                             await provider.saveData(newUser);
                              Fluttertoast.showToast(msg: "Sign in Successful!",gravity: ToastGravity.BOTTOM,backgroundColor: Colors.black,toastLength: Toast.LENGTH_SHORT);
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));

                          }
                        }, child: Text("Sing Up Now",style: TextStyle(color: Color(0xff0D98FD),fontSize: 20,fontWeight: FontWeight.w600),)),
                  ),
                  Text.rich(
                    TextSpan(text: "Already have an account?",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.w400),
                      children:[
                        TextSpan(
                          text: "Sing In",style: TextStyle(fontSize: 16,color:  Colors.black,fontWeight: FontWeight.w600),
                          recognizer:TapGestureRecognizer()..onTap=()=>Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInScreen(),)),
                        ),
                      ],
                  ),)
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }
}

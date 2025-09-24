import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/views/task_screen/home_screen.dart';
import 'package:todo_app/views/auth/sign_up_screen.dart';

import '../../providers/auth/auth_provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  var emailController=TextEditingController();
  var passwordController=TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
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
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.only(left: 10,right: 10),
              child: Column(
                spacing: 20,
                children: [
                  SizedBox(height: 50,),
                  Image.asset("assets/image/img.png",height: 60,width: 60,),
                  Text("Hi...!",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w600),),
                  Text("SignIn to continue",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w400),),
                  TextFormField(
                    controller: emailController,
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
                      if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
                          .hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  Consumer<AuthProvider>(
                    builder: (BuildContext context, value, Widget? child) {
                      return TextFormField(
                        controller: passwordController,
                        obscureText: value.isPasswordShow,
                        decoration: InputDecoration(
                            labelText: "Enter Your Password",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            fillColor: Colors.white,
                            filled: true,
                          suffixIcon: IconButton(onPressed: () {
                            value.hideShow();
                          }, icon: Icon(value.isPasswordShow?Icons.visibility_off:Icons.visibility)),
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
                          if(formKey.currentState!.validate()) {
                            final provider=Provider.of<AuthProvider>(context,listen: false);
                            var enteredEmail = emailController.text.trim();
                            var enteredPassword = passwordController.text.trim();

                           bool matchData =await provider.matchData(enteredEmail, enteredPassword);
                            if (matchData) {
                              await provider.loadData();
                              Fluttertoast.showToast(msg: "Sign in Successful!",
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.black,
                                  toastLength: Toast.LENGTH_SHORT
                              );
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                            }
                            else {
                              Fluttertoast.showToast(msg: "Invalid credentials!",
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.black,
                                  toastLength: Toast.LENGTH_SHORT
                              );
                            }
                          }
                        }, child: Text("Sing In Now",style: TextStyle(color: Color(0xff0D98FD),fontSize: 20,fontWeight: FontWeight.w600),)),
                  ),
                  Text.rich(
                    TextSpan(text: "Don't have an account?",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.w400),
                      children:[
                        TextSpan(
                          text: "Sing Up",style: TextStyle(fontSize: 16,color:  Colors.white,fontWeight: FontWeight.w600),
                          recognizer:TapGestureRecognizer()..onTap=()=>Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(),)),
                        ),
                      ],
                    ),)
                ],
              ),
            ),
          ),
        ),
      ),
    ));  }
}

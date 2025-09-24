import 'package:flutter/material.dart';
import 'package:todo_app/views/auth/sign_in_screen.dart';
import 'package:todo_app/views/auth/sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
              gradient: RadialGradient(
                  colors: [Color(0xFFC9E3EA),Color(0xFFA3A9AA),Color(0xff42c2e2)],
                center: Alignment(0, -0.6), // Slightly above center
                radius: 1.2, // Wider spread
                stops: [0.0, 0.6, 1.2], //

              )
          ),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 150,),
                Image.asset("assets/image/img.png",height: 60,width: 60,),
                SizedBox(height: 20,),
                Text("Welcome !",style: TextStyle(color: Colors.black,fontWeight:FontWeight.w800,fontSize: 40),),
                SizedBox(height: 20,),
                Text("We're glad that you are here.",style: TextStyle(color: Colors.black,fontWeight:FontWeight.w500,fontSize: 25),),
                SizedBox(height: 30,),
                SizedBox(
                  width: 250,
                  height: 50,
                  child: ElevatedButton(
                    style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.white)),
                    onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>SignUpScreen(),));
                    },child: Text("Sing Up",style: TextStyle(color: Color(0xff0D98FD),fontSize: 20,fontWeight: FontWeight.w600),)
                  ),
                ),

                SizedBox(height: 30,),

                SizedBox(
                  width: 250,
                  height: 50,
                  child: ElevatedButton(
                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.white)),
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>SignInScreen(),));
                      },child: Text("Sing in",style: TextStyle(color: Color(0xff0D98FD),fontSize: 20,fontWeight: FontWeight.w600),)
                  ),
                ),
              ],
            ),
          ),
        )
    ));
  }
}

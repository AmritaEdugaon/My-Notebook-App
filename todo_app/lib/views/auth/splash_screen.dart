import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3),()async{
      var provider=Provider.of<AuthProvider>(context,listen: false);
      await provider.whereToGo(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
              colors: [Color(0xFFC9E3EA),Color(0xFFA3A9AA),Color(0xff42c2e2)],
            center: Alignment(0, -0.6), // Slightly above center
            radius: 1.2, // Wider spread
            stops: [0.0, 0.5, 1.2], //

          )
        ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 200,),
              Image.asset("assets/image/img.png",height: 60,width: 60,),
              SizedBox(height: 20,),
              Text("My NoteBook",style: TextStyle(color: Colors.black,fontWeight:FontWeight.w800),)
            ],
          ),
        ),
      )
    ));
  }
}

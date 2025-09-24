import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/auth/auth_provider.dart';
import 'package:todo_app/providers/pick_provider.dart';
import 'package:todo_app/providers/task_provider/task_provider.dart';
import 'package:todo_app/views/auth/splash_screen.dart';

void main(){
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => AuthProvider(),),
    ChangeNotifierProvider(create: (context) => TaskProvider(),),
    ChangeNotifierProvider(create: (context) => PicProvider(),)
  ],child: MyApp(),));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

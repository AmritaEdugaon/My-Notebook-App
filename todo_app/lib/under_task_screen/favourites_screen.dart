import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/under_task_screen/task_information.dart';
import 'package:todo_app/views/task_screen/task_screen.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Task Information", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),)
        ),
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
          child:ListView.separated(
            itemBuilder:  (context, index) {
              return Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  title: Text("title"),
                  subtitle: Text("depreciation"),
                  leading: Icon(Icons.star,color: Colors.yellowAccent.shade200,),
                  trailing: Text("completed"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>TaskScreen(),));
                  },
                ),
              );
            }, separatorBuilder: (context, index) => SizedBox(height: 10,),
            itemCount:10,),
        ),
      ),
    );
  }
}

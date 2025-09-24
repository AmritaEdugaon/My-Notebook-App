import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/under_task_screen/task_information.dart';
import '../../providers/task_provider/task_provider.dart';

class CompletedScreen extends StatefulWidget {
  const CompletedScreen({super.key});

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<TaskProvider>(context);
    return Scaffold(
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
            final completedTask=provider.completedTask()[index];
            return Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                title: Text(completedTask["title"]),
                subtitle: Text(completedTask["description"]),
                trailing: Text(completedTask["status"]),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TaskInformation(task: completedTask,),));
                },
              ),
            );
          }, separatorBuilder: (context, index) => SizedBox(height: 10,),
          itemCount:provider.completedTask().length,),
      ),
    );
  }
}

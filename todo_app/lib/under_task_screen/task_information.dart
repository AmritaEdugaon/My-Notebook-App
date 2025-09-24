import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/task_provider/task_provider.dart';

import '../views/task_screen/home_screen.dart';


class TaskInformation extends StatefulWidget {
  final Map<String, dynamic> task;
  const TaskInformation({super.key,required this.task});

  @override
  State<TaskInformation> createState() => _TaskInformationState();
}

class _TaskInformationState extends State<TaskInformation> {
  @override
  void initState() {
    super.initState();
    final provider=Provider.of<TaskProvider>(context,listen: false);
    var task=widget.task;
    provider.setTaskForEdit(task);
  }
  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<TaskProvider>(context);
    var task=widget.task;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff42c2e2),
          title: Text("Task Information",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w600),),
        ),
        body: ListView(
          padding: EdgeInsets.all(10),
          children: [
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                   controller: provider.titleController,
                  decoration: InputDecoration(border: InputBorder.none),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Container(
              height: 100,
              decoration: ShapeDecoration(
                  color: Colors.blueGrey.shade100,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                    controller:provider.descriptionController,
                  decoration: InputDecoration(border:InputBorder.none),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.red),),
                    onPressed: () async {
                    var taskId=widget.task["id"];
                    await provider.deleteTask(taskId);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                }, child: Text("Delete",style: TextStyle(color: Colors.black),)),

                ElevatedButton(
                    style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Color(0xff42c2e2)),),
                    onPressed: () async {
                      var updateId=widget.task["id"];
                      await provider.updateData(updateId);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                    }, child: Text("Save Changed",style: TextStyle(color: Colors.black),)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

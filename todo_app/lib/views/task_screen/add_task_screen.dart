import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider/task_provider.dart';
import '../../widget/task_status.dart';
import 'home_screen.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TaskStatus? status=TaskStatus.pending;

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<TaskProvider>(context);
    return SafeArea(child: Scaffold(
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
        Text("Create New Task",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.w600),),
        SizedBox(height: 20,),
        TextFormField(
          controller: provider.titleController,
          keyboardType: TextInputType.multiline,
          minLines: 1,
          maxLines: null,
          decoration: InputDecoration(
            disabledBorder: InputBorder.none,
              fillColor: Colors.blueGrey.shade100,
              filled: true,
              hintText: "Tittle",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if(value==null||value.isEmpty){
              return "Please Enter Tittle";
            }
            return null;
          },
        ),
        SizedBox(height: 20,),
        TextFormField(
          controller: provider.descriptionController,
          keyboardType: TextInputType.multiline,
          minLines: 1,
          maxLines: null,
          decoration: InputDecoration(
            disabledBorder: InputBorder.none,
              fillColor: Colors.blueGrey.shade100,
              filled: true,
              hintText: "Description",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if(value==null||value.isEmpty){
              return "Please Enter Description";
            }
            return null;
          },
        ),
          SizedBox(height: 20,),
          Text("Status",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.w600),),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: RadioListTile<TaskStatus>(
                  title: Text("Completed",style: TextStyle(fontSize: 14),),
                  value: TaskStatus.completed,
                  groupValue: status,
                  onChanged: (value) {
                    setState(() => status = value);
                  },
                ),
              ),
              Expanded(
                child: RadioListTile<TaskStatus>(
                  title: Text("Pending",style: TextStyle(fontSize: 14),),
                  value: TaskStatus.pending,
                  groupValue: status,
                  onChanged: (value) {
                    setState(() => status = value);
                  },
                ),
              ),
            ],
          ),
          ElevatedButton(
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Color(0xff42c2e2))),
              onPressed: (){
                provider.status=status;
                provider.addTask();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
          }, child: Text("Create Task",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),))
      ],),
    ));
  }
}



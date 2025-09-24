import 'package:flutter/cupertino.dart';
import '../../services/db/task_database.dart';
import '../../widget/task_status.dart';

class TaskProvider with ChangeNotifier {

  var titleController=TextEditingController();
  var descriptionController=TextEditingController();
  TaskStatus? status=TaskStatus.pending;

  int? taskId;
  List<Map<String,dynamic>>taskList=[];

  TaskProvider(){
    getTask();
  }

  //task get
   getTask() async {
    var tasks = await TaskDatabase.getTask();
    if (tasks != null) {
      taskList.clear();
      taskList.addAll(tasks);
      notifyListeners();
    }
  }

  //task add
  addTask() async {
    final newTask = {
      "title": titleController.text.trim(),
      "description": descriptionController.text.trim(),
      "status": status.toString().split('.').last,
    };
    taskId = await TaskDatabase.insertTask(newTask);
     getTask();
  }

  //deleted task
  Future<int?>deleteTask(int id) async {
    var deleteData=await TaskDatabase.deleteTask(id);
    getTask();
    return deleteData;
  }
  //update task
  Future<int?>updateData(int id) async {
    final newData={
      "title":titleController.text.trim(),
      "description":descriptionController.text.trim(),
      "status":status.toString().split('.').last,
    };
    final taskId=await TaskDatabase.updateTask(id, newData);
    getTask();
    return taskId;
  }

 // for filtering taskStatus
  List<Map<String,dynamic>> completedTask(){
    return taskList.where((task)=>task['status']=='completed').toList();
  }
  //Pending status
  List<Map<String,dynamic>> pendingTask(){
    return taskList.where((task)=>task['status']=='pending').toList();

  }

  //for task edit
  void setTaskForEdit(Map<String,dynamic> task){
    titleController.text = task['title'];
    descriptionController.text = task['description'];
    status = task['status'] == 'completed' ? TaskStatus.completed : TaskStatus.pending;
  }
}
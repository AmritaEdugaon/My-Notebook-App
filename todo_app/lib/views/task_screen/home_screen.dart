import 'dart:io';
import 'dart:ui';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/views/task_screen/add_task_screen.dart';
import 'package:todo_app/views/task_screen/pending_taskscreen.dart';
import 'package:todo_app/under_task_screen/profile_screen.dart';
import 'package:todo_app/views/task_screen/task_screen.dart';
import '../../providers/auth/auth_provider.dart';
import '../../providers/pick_provider.dart';
import 'completed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final drawerKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AuthProvider>(context);
    var picProvider=Provider.of<PicProvider>(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        key: drawerKey,
        appBar: AppBar(
          backgroundColor: const Color(0xff42c2e2),
          title: const Text(
            "My NoteBook",
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                drawerKey.currentState!.openEndDrawer();
              },
              icon: const Icon(Icons.more_vert, color: Colors.black),
            )
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: "Tasks"),
              Tab(text: "Completed"),
              Tab(text: "Pending"),
            ],
          ),
        ),
        endDrawer: Drawer(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                const SizedBox(height: 50),
                Row(
                  children: [
                    IconButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));
                    }, icon:picProvider.loadImage()==null?Icon(CupertinoIcons.person_circle_fill, size: 60):CircleAvatar(
                      radius: 30,
                      backgroundImage:FileImage(File(picProvider.userPic!.path))
                    ),
                    ),
                    const SizedBox(width: 10),
                    TextButton(onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));
                      }, child: const Text("Your Profile", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,))
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Icon(Icons.list),
                  title: TextButton(onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                  }, child: Text(
                    "All Task",
                    style: TextStyle(fontSize: 18),
                  ),)
                ),
                ListTile(
                  leading: Icon(Icons.star),
                  title: TextButton(onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                  }, child: Text("Favourites", style: TextStyle(fontSize: 18),),)
                ),
                ListTile(
                  leading: Icon(Icons.folder),
                  title:TextButton(onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                  }, child:  Text("Folder", style: TextStyle(fontSize: 18),),)
                ),
                const Spacer(),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.red),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("LogOut"),
                          content: const Text(
                              "Are you sure you want to log out?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("No"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                provider.logOut(context);
                                Fluttertoast.showToast(
                                  msg: "LogOut Successful!",
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.black,
                                  toastLength: Toast.LENGTH_SHORT,
                                );
                              },
                              child: const Text("Yes"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text(
                    "LogOut",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        //call all screen
        body: const TabBarView(
        children: [
          TaskScreen(),
            CompletedScreen(),
            PendingTaskScreen(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.black,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddTaskScreen(),
              ),
            );
          },
          child: const Icon(
            CupertinoIcons.plus,
            color: Color(0xff42c2e2),
          ),
        ),
      ),
    );
  }
}


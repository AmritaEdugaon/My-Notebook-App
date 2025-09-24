import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/pick_provider.dart';

import '../providers/auth/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    final provider=Provider.of<AuthProvider>(context,listen: false);
    provider.setControllersFromUser();
  }
  @override
  Widget build(BuildContext context) {
   var provider=Provider.of<AuthProvider>(context);
    var picProvider=Provider.of<PicProvider>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff42c2e2),
        title: Text("Your Account" ,style: TextStyle(
          fontSize: 20,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),),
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
        child: ListView(
          padding: EdgeInsetsGeometry.all(10),
          children: [
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               TextButton(onPressed: () {
                 Navigator.pop(context);
               },child:  Text("Cancel", style: TextStyle(
                 fontSize: 20,
                 color: Colors.red,
                 fontWeight: FontWeight.w600,
               ),),),

                TextButton(onPressed: () {
                  picProvider.loadImage();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Saved Successfully")));
                }, child: Text("Save",style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),))
              ],
            ),
            //profile
            Center(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(100),
                    child:Container(
                      height: 150,
                      width: 150,
                      color: Colors.blue.shade400,
                      child: picProvider.userPic==null ? Icon(Icons.person,color: Colors.white,size: 70,):Image.file(File(picProvider.userPic!.path),fit: BoxFit.cover,),
                    ),
                  ),
                  Positioned(
                    top:100,
                    left: 80,
                    child: IconButton(onPressed: () {
                      showModalBottomSheet(context: context, builder: (context) {
                        return SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Container(height: 5,width: 50,color: Colors.black,),
                                  ),
                                ),
                                Row(
                                  verticalDirection: VerticalDirection.down,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                    Column(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.blueGrey.shade200,
                                          radius: 30,
                                          child: IconButton(onPressed: () {
                                            picProvider.openCamera();
                                          }, icon:  Icon(CupertinoIcons.photo_camera,color:Colors.blue.shade400,size: 30,),
                                        ),),
                                        Text("Camera", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),)
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.blueGrey.shade200,
                                          radius: 30,
                                          child: IconButton(onPressed: () {
                                            picProvider.openGallery();
                                          }, icon: Icon(Icons.photo_camera_back_outlined,color: Colors.blue.shade400,size: 30,)),
                                        ),
                                        Text("Gallery", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),)
                                      ],
                                    ),
                                    Column(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: Colors.blueGrey.shade200,
                                            radius: 30,
                                            child: IconButton(onPressed: () {
                                              picProvider.deletedImage();
                                            }, icon: Icon(Icons.delete,color: Colors.blue.shade400,size: 30,)),
                                          ),
                                          Text("Delete", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),)
                                        ],
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },);
                    }, icon: Icon(CupertinoIcons.plus_circle_fill,color: Colors.white,size: 40,)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Card(
              child: ListTile(
                title: Text("Name", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),),
                subtitle: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                          controller:provider.firstNameController,
                        decoration: InputDecoration(border: InputBorder.none),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                          controller:provider.lastNameController,
                        decoration: InputDecoration(border:InputBorder.none),
                      ),
                    ),
                  ],
                ),
                leading: Icon(Icons.person,color: Colors.blue.shade400,size: 30,),
              ),
            ),
            SizedBox(height: 10,),
            Card(
              child: ListTile(
                title: Text("Email", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600,),),
                subtitle: TextFormField(
                    controller:provider.emailController,
                  decoration: InputDecoration(border:InputBorder.none),

                ),
                leading: Icon(Icons.email,color: Colors.blue.shade400,size: 30,),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}

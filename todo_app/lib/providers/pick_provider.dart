import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PicProvider with ChangeNotifier {
  var imagePicker=ImagePicker();
  XFile? userPic;

  openCamera() async {
    var image=await imagePicker.pickImage(source: ImageSource.camera);
    if(image!=null){
      userPic=image;
      final pref=await SharedPreferences.getInstance();
      pref.setString("profile_pic", image.path);
      notifyListeners();
    }
  }
  openGallery() async {
    var image=await imagePicker.pickImage(source: ImageSource.gallery);
    if(image!=null){
      userPic=image;
      var pref=await SharedPreferences.getInstance();
      pref.setString("profile_pic", image.path);
      notifyListeners();
    }
  }
  loadImage() async {
    var pref=await SharedPreferences.getInstance();
    final path =pref.getString("profile_pic");
    if(path!=null){
      userPic=XFile(path);
      notifyListeners();
    }
  }
  deletedImage() async {
    var pref=await SharedPreferences.getInstance();
    pref.remove("profile_pic");
    userPic=null;
    notifyListeners();
  }
  updatedImage() async {
    var pref=await SharedPreferences.getInstance();
    var newPic=pref.getString("profile_pic");
    if(newPic!=null){
      userPic=XFile(newPic);
      notifyListeners();
    }else{
      userPic=null;
      notifyListeners();
    }
  }
}
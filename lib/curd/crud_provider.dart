import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class CrudProvider with ChangeNotifier{
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  final CollectionReference users =
  FirebaseFirestore.instance.collection('users');

  // Create
  Future<void> addUser(String name, String age) async {
    await users.add({'name': name, 'age': int.parse(age)});
  }

  // Update
  Future<void> updateUser(String id, String newName) async {
    await users.doc(id).update({'name': newName});
  }

  // Delete
  Future<void> deleteUser(String id) async {
    await users.doc(id).delete();
  }


  addUserButtom(){
    if (nameController.text.isNotEmpty &&
        ageController.text.isNotEmpty) {
      addUser(nameController.text, ageController.text);
      nameController.clear();
      ageController.clear();
    }
  }

  updateUserData(){}


  showUserData(){

  }


  deleteButtom(){


  }

  updateButtom(){

  }

}
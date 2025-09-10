// ignore_for_file: non_constant_identifier_names, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trythings/compnents/textfeildform.dart';
import 'package:trythings/pages/home.dart';

FirebaseFirestore firestore = FirebaseFirestore.instance;

class Addcategory extends StatefulWidget {
  const Addcategory({super.key});
  static const String screenRoute = 'addcetegory';

  @override
  State<Addcategory> createState() => _AddcategoryState();
}

class _AddcategoryState extends State<Addcategory> {
  GlobalKey<FormState> Formstate = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();

  CollectionReference categories = FirebaseFirestore.instance.collection(
    'categories',
  );
  Addcategory() async {
    try {
      if (Formstate.currentState!.validate()) {
        DocumentReference response = await categories.add({'name': name.text});
        Navigator.pushReplacementNamed(context, Home.screenRoute);
      }
    } catch (e) {
      print('error $e');
    }
  }

  Future<void> addUser() {
    // Call the user's CollectionReference to add a new user
    return categories
        .add({'name': name.text})
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("add category")),
      body: Form(
        key: Formstate,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                children: [
                  Customtextform(
                    hinttext: 'enter name',
                    mycontrol: name,
                    validator: (val) {
                      if (val == "") {
                        return "cant yo be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // firestore.collection("categories").add({"name":name});
                      Addcategory();
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        const Color.fromARGB(255, 246, 71, 18),
                      ),
                      padding: WidgetStateProperty.all(EdgeInsets.all(12)),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: Text(
                      "add",
                      style: TextStyle(fontSize: 19, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

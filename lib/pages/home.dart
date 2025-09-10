// ignore_for_file: use_build_context_synchronously, unused_import

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:trythings/pages/addcategory.dart';
import 'package:trythings/pages/signin.dart';
import 'package:trythings/pages/welcome.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  static const String screenRoute = 'home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<QueryDocumentSnapshot> data = [];
  bool islodding = true;
  getdata() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("categories")
        .get();
    data.addAll(querySnapshot.docs);
    islodding = false;
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    getdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("home"),
        actions: [
          IconButton(
            onPressed: () async {
              GoogleSignIn googleSignIn = GoogleSignIn();
              googleSignIn.disconnect();
              await FirebaseAuth.instance.signOut();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Welcome.screenRoute, (route) => false);
            },
            icon: Icon(Icons.close),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, Addcategory.screenRoute);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: islodding == true
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 160,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onLongPress: () {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.success,
                      animType: AnimType.rightSlide,
                      title: 'Dialog Title',
                      desc: 'are you sure tht you want delet this shit.',
                      btnCancelOnPress: () {},
                      btnOkOnPress: () async {
                        await FirebaseFirestore.instance
                            .collection("categories")
                            .doc(data[index].id)
                            .delete();
                            Navigator.pushReplacementNamed(context, Home.screenRoute);
            
                      },
                    ).show();
                  },
                  child: Card(
                    child: Container(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          // Image.asset("name", height: 100),
                          Text("${data[index]["name"]}"),
                        ],
                      ),
                    ),
                  ),
                );
              },

              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.pushReplacementNamed(context, Addcategory.screenRoute);
              //   },
              //   style: ButtonStyle(
              //     backgroundColor: WidgetStateProperty.all(
              //       const Color.fromARGB(255, 246, 71, 18),
              //     ),
              //     padding: WidgetStateProperty.all(EdgeInsets.all(12)),
              //     shape: WidgetStateProperty.all(
              //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              //     ),
              //   ),
              //   child: Text(
              //     "Sign with google",
              //     style: TextStyle(fontSize: 19, color: Colors.white),
              //   ),
              // ),
            ),
    );
  }
}

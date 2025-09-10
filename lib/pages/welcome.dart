import 'package:flutter/material.dart';
import 'package:trythings/pages/Signup.dart';
import 'package:trythings/pages/signin.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});
  static const String screenRoute = 'welcome';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
              Text("welcome",style:TextStyle(fontSize: 25),),
              SizedBox(height: 50,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () {Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => Signin(),
                ),
              );},
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 23, 123, 195)),
                      padding: WidgetStateProperty.all(EdgeInsets.all(12)),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: Text("Sign in", style:TextStyle(fontSize: 19,color: Colors.white),),
                  ),
                  SizedBox(height: 20,),
                  ElevatedButton(
                    onPressed: () {  Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => Signup(),
                ),
              );},
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 18, 151, 246)),
                      padding: WidgetStateProperty.all(EdgeInsets.all(12)),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: Text("Sign up", style:TextStyle(fontSize: 19,color: Colors.white),),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

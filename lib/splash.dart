import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:AppBookStore/Admin/admin_home.dart';


import 'package:AppBookStore/Auth/login.dart';
import 'package:AppBookStore/home.dart';
import 'package:AppBookStore/onboardingScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
   SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
 void navigate(context){
Timer(Duration(seconds: 3), () async{
  final user= FirebaseAuth.instance.currentUser?.email;
  if(user==null) 
  
 {
 final SharedPreferences prefs= await SharedPreferences.getInstance();
    bool isFirst=prefs.getBool('isFirst')??true;
    if(isFirst){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Onboardingscreen(),));

    }
    else{
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage(),));
 }

 }
  else {
   
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage(),));

    
}

},);

 }

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigate(context);
  }
  @override
  
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.amber[300],
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_stories,size: 150,color: Colors.black,),
          SizedBox(height: 5,),
          Text("AppBookStore ",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32),),
          SizedBox(height: 5,),
          Text("Your Next Story Awaits.",style: TextStyle(fontSize: 16),)

        ],
      ),),
    );
  }
}
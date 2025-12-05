import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharred_prefrances/home.dart';
import 'package:sharred_prefrances/login.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  islogin();
  }
  void islogin()async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    bool islogin = sp.getBool('islogin') ?? false;

    if (islogin){
  Timer(Duration(seconds: 3), () { 
      Navigator.push(context, MaterialPageRoute(builder: (context) => home()));
      
    });
    }
    else{
        Timer(Duration(seconds: 3), () { 
      Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
      
    });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image(
        height:   double.infinity,
        fit: BoxFit.fitHeight,
        image: NetworkImage('https://images.pexels.com/photos/13674223/pexels-photo-13674223.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load')),
    );
  }
}
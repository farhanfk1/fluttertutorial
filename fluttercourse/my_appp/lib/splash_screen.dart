import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_appp/login.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () { 
       Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Login()));
                            
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [redcolor, blueColor])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             SizedBox(
                        height: 20,
                      ),
                      Container(
                        height: 80,
                        child: Image.asset('assets/logo.png'),
                      ),
                      SizedBox(
                        height: 40,
                      ),
            Text(
              
              'Become a Developer'.toUpperCase(),
              style: TextStyle( letterSpacing: 1,
                  color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

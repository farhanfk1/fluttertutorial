import 'package:flutter/material.dart';
import 'package:practice/UTILS/routes_names.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen one'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
            onTap: (){
              
             Navigator.pushNamed(context, RouteName.screen2 ,
             arguments: {
               'node': 'farhan khan',
              'flutter': 'Good for app dev'
             }
             );
             
            },
              child: Container(
                height: 50,
                color: Colors.green,
                child: const Center(child: Text('Screen11')),
              ),
            )
          ],
        ),
      ),
    );
  }
}
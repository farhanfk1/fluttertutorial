import 'package:flutter/material.dart';
import 'package:practice/UTILS/routes_names.dart';

class Screen2 extends StatefulWidget {
   dynamic data;
   Screen2({super.key, required this.data});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(widget.data['node']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
                Navigator.pushNamed(context, RouteName.screen3 );
              },
              child: Container(
                height: 50,
                                color: Colors.black,

                child: const Center(child: Text('Screen22')),
              ),
            )
          ],
        ),
      ),
    );
  }
}
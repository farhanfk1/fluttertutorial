import 'package:flutter/material.dart';
import 'package:practice/UTILS/routes_names.dart';

class Screen3 extends StatefulWidget {

  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen Three'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.popAndPushNamed(context, RouteName.screen2);
              },
              child: Container(
                height: 50,
                                color: Colors.orange,

                child: const Center(child: Text('Screen33')),
              ),
            )
          ],
        ),
      ),
    );
  }
}